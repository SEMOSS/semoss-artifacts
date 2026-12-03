# AGENTS.md — semoss-artifacts

**GitHub**: `github.com/SEMOSS/semoss-artifacts`  
**Purpose**: Production deployment glue for SEMOSS — Docker image build scripts, Maven artifact unpacking POMs, canonical config file templates, and the runtime configuration shell scripts that run inside every SEMOSS container.

---

## What this repo is

semoss-artifacts does two things:

1. **Build-time**: Downloads versioned SEMOSS Maven artifacts (Monolith WAR, semosshome, SemossWeb) and the canonical config templates (`x/`) into the Docker image.
2. **Runtime**: Provides a library of shell scripts (`artifacts/scripts/`) that translate container env vars into live config files (via `sed`) before Tomcat starts.

It is cloned into every production image at `/opt/semoss-artifacts` and its `artifacts/scripts/` directory is on `PATH`.

---

## Directory layout

```
semoss-artifacts/
├── artifacts/
│   ├── scripts/          # ~100 runtime config scripts (runCS.sh, set*.sh, custom*.sh, etc.)
│   ├── dockerBuilder_scripts/   # Maven POMs + files used only during docker build
│   │   ├── web.xml               # Injected into Monolith WAR at build time (see Dockerfile.tomcat)
│   │   ├── server.xml            # Tomcat server.xml
│   │   ├── context-*.xml         # Tomcat context configs (with/without link)
│   │   ├── semoss-pom.xml / monolith-pom.xml / semoss-ui-pom.xml   # Alternate build POMs
│   │   ├── install_java.sh
│   │   ├── install_Playwright_linux_dependencies.sh
│   │   └── download_license_jars.sh
│   ├── home/pom.xml      # Maven: downloads + unpacks semosshome tar.gz → /opt/semosshome
│   ├── war/pom.xml       # Maven: downloads + unpacks Monolith WAR → $TOMCAT_HOME/webapps/Monolith
│   ├── web/pom.xml       # Maven: downloads + unpacks SemossWeb → $TOMCAT_HOME/webapps/SemossWeb
│   ├── lib/pom.xml       # Maven: downloads + unpacks Monolith lib JARs → $TOMCAT_HOME/webapps/Monolith
│   └── cluster/pom.xml   # For cluster/multi-node builds
├── x/
│   ├── web.xml           # Canonical Monolith web.xml (deployed to WEB-INF/ at build time)
│   ├── RDF_Map.prop      # Core SEMOSS runtime config (engine watchers, data paths, feature flags)
│   ├── social.properties # OAuth/SSO provider config template (filled by setSocialProps.sh)
│   ├── log4j2.xml        # Logging config
│   └── quartz.properties # Quartz scheduler config
└── settings/
    └── settings.xml      # Maven settings for pulling from SEMOSS's Maven repo (Sonatype)
```

---

## How the Docker image is built

All production Dockerfiles (`Dockerfile.ubuntu22.04`, `.ubi8`, `.ubi9`, `.nvidia.*`) follow this two-stage pattern:

### Stage 1 — `mavenpuller`

```dockerfile
RUN cd /opt && git clone https://github.com/SEMOSS/semoss-artifacts \
    && chmod 777 /opt/semoss-artifacts/artifacts/scripts/*.sh \
    && /opt/semoss-artifacts/artifacts/scripts/update_latest_dev.sh
```

`update_latest_dev.sh` does:
1. Queries `oss.sonatype.org` for the latest published `org.semoss:monolith` version (or uses `$SEMOSS_VERSION` env var to pin a specific version).
2. Runs `mvn clean install` in each of `artifacts/home/`, `artifacts/war/`, `artifacts/web/`, `artifacts/lib/` — each POM uses the Maven dependency plugin to download and unpack the corresponding Maven artifact.
3. Copies the unpacked artifacts to their destinations:
   - `artifacts/home/semoss-*/` → `/opt/semosshome`
   - `artifacts/web/semoss-*/`  → `$TOMCAT_HOME/webapps/SemossWeb`
   - `artifacts/war/monolith-*/` → `$TOMCAT_HOME/webapps/Monolith`
   - `artifacts/lib/monolith-*/` → `$TOMCAT_HOME/webapps/Monolith`
4. Copies config templates from `x/` to their live locations:
   - `x/RDF_Map.prop`     → `/opt/semosshome/RDF_Map.prop`
   - `x/social.properties`→ `/opt/semosshome/social.properties`
   - `x/log4j2.xml`       → `/opt/semosshome/log4j2.xml`
   - `x/web.xml`          → `$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml`

### Stage 2 — `final`

The final image copies `/opt` from the `mavenpuller` stage, installs Python/system deps, and sets:
```dockerfile
ENV PATH=$VIRTUAL_ENV/bin:$PATH:...:$JAVA_HOME/bin:/opt/semoss-artifacts/artifacts/scripts
WORKDIR /opt/semoss-artifacts/artifacts/scripts
CMD ["bash", "-c", "exec $TOMCAT_HOME/bin/start.sh"]
```

`Dockerfile.tomcat` is the exception — it clones semoss-artifacts into `/tmp/` during build, uses `dockerBuilder_scripts/web.xml` as a build-time override rather than `x/web.xml`, then discards the clone.

---

## Runtime: how containers start

The default CMD for Ubuntu/UBI images starts Tomcat directly. For deployments that need env-var-driven configuration (i.e., almost all production deployments), the container entrypoint is overridden to call one of these scripts:

### `runCS.sh` — primary production entrypoint

1. Resolves `$TOMCAT_HOME` (if the env var is not set, discovers the highest-versioned `/opt/apache-tomcat-*` directory).
2. Stops Tomcat (`stop.sh`).
3. Reads env vars and conditionally calls `set*.sh` / `custom*.sh` scripts to mutate config files in place.
4. Calls a fixed set of "always run" scripts unconditionally at the end (e.g., `setModelInferenceLogsEnabled.sh`, `setScheduler.sh`, `setSecrets.sh`, `setR.sh`, `setPy.sh`, etc.).
5. Starts Tomcat (`start.sh`).

`runConfiguration.sh` is identical but omits `setAuditLogsEnabled.sh` and `setPlaywrightExport.sh` — it is the older variant.

`run.sh` is the minimal entrypoint: resolves `$TOMCAT_HOME` and runs `catalina.sh run` foreground with no configuration step.

---

## Config injection: the sed pattern

Every `set*.sh` script mutates a live config file using `sed -i`. Two patterns are used:

**Placeholder replacement** — `RDF_Map.prop` and `quartz.properties` still use `<PLACEHOLDER>` sentinels (e.g. `setQuartzProps.sh`):

**Line replacement** — `web.xml` and all of `social.properties` use key-pattern replacement. `social.properties` no longer contains any `<PLACEHOLDER>` sentinels: every value ships blank or with a real default (login toggles default to `false`) and is set by matching on the key, so an unset env var leaves a clean blank/default rather than a stray `<TOKEN>`:
```bash
sed -i "s@native_login.*@native_login\t$ENABLE_NATIVE@g" /opt/semosshome/social.properties
sed -i '/<web-app.*/,/<\/web-app>/ { ... s/false/true/ }' $TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml
```

**OAuth provider loop** — in `setSocialProps.sh` the OAuth/SSO providers (`adfs dropbox forgerock generic github gitlab google jira keycloak linkedin ms okta salesforce servicenow siteminder surveymonkey twitter`) all share the same uniform key set, so they are filled by a single loop rather than a copy/pasted block each. Env vars are read as `${PROVIDER}_${SUFFIX}` (e.g. `GOOGLE_CLIENT_ID`, `OKTA_JSON`, `MS_GROUP_URL`) and applied via the `set_prop` helper (which escapes `\ & |` so secrets/URLs/scopes are written verbatim). Each provider's `{provider}_login` toggle defaults to `false` and is flipped to `true` when `ENABLE_{PROVIDER}=true`. To add a provider: add its prefix to `OAUTH_PROVIDERS` and a matching key block in `x/social.properties`. To add a shared key across all providers: add one `ENV_SUFFIX:propKey` pair to `OAUTH_KEYS`. Provider-specific keys (`dropbox_role`, `ms_authority/tenant`, `ms_graphapi_*`, `servicenow_instance_url`, `siteminder_tenant`) and non-OAuth logins (native, api_user, cac, saml, windows_user, linotp, ldap, smtp) are handled outside the loop. CAC, SAML and Windows user logins toggle with `ENABLE_{CAC|SAML|WINDOWS_USER}=true`; SAML attribute mappings come from `SAML_{ID|NAME|EMAIL|USERNAME|GROUPS|PROVIDER}`.

Scripts that target `web.xml` mutate `$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml`. Scripts that target RDF_Map mutate `/opt/semosshome/RDF_Map.prop`.

---

## Key config files

### `x/web.xml` → `$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml`

The canonical Servlet deployment descriptor for Monolith. Contains:
- Filter chain: `SetCharacterEncoding` → `HeaderSecurityFilter` → `StartUpSuccessFilter` → `NoUserExistsFilter` → `SessionCounterExceededFilter` → `MemoryCheckFilter` → `ShareSessionFilter` → `ApiUserLoginFilter` → `UserAccessKeyFilter` → `CodeAssistantFilter` → `OpenAIFilter` → `SchedulerFilter` → `NoUserInSessionFilter` → `AccountLockedFilter` → `AdminStartupFilter` → `PublicHomeCheckFilter`
- **Commented-out** optional filters (toggled by `set*.sh` at runtime): CSRF (`<!--CSRF_FILTER_FLAG_START...END-->`), CORS (`<!--CORS_FILTER_FLAG...END-->`), SAML/SSO/CAC/PIV/Waffle — the comment delimiters are the sed targets
- Servlet mappings: `MainApplication` (`/api/*`), `AdminApplication` (`/adminconfig/*`), `SamlVerifierServlet`
- Context params: RDF-MAP path (`/opt/semosshome/RDF_Map.prop`), log4j config, file upload paths

### `x/RDF_Map.prop` → `/opt/semosshome/RDF_Map.prop`

Core SEMOSS backend config. Key sections:
- **Engine watchers**: `SMSSWebWatcher` (databases), `SMSSStorageWatcher`, `SMSSModelWatcher`, `SMSSVectorWatcher`, `SMSSFunctionWatcher`, `SMSSGuardrailWatcher`, `ProjectWatcher` — each defines a directory under `/opt/semosshome/` to scan for `.smss` files
- **Paths**: `BaseFolder`, `SOCIAL`, `ADDITIONAL_REACTORS`, `EMAIL_TEMPLATES`, `INSIGHT_CACHE_DIR`
- **Python/R runtime**: `USE_PYTHON`, `PYTHONHOME`, `PY_SERVER_USER`; `USE_R`, `R_MEM_LIMIT`, `IS_USER_RSERVE`, `RSERVE_CONNECTION_POOL_SIZE`
- **Sandbox**: `CHROOT_ENABLE` (jail on/off), `SANDBOX_MODE` (`FAKECHROOT`, `NAMESPACE`, `NONO` or `OPENSHELL`), `SANDBOX_*`, `NAMESPACE_*` and the `NONO_*` and `OPENSHELL_*` blocks. Every key per sandbox with its default is in the Semoss repo at `docs/deployment/sandbox_settings_reference.md`
- **Feature flags**: `MODEL_INFERENCE_LOGS_ENABLED`, `CHROOT_ENABLE`, `USER_TRACKING_ENABLED`, `PLAYWRIGHT_EXPORT`, `SECRET_STORE_ENABLED`, `VIRUS_SCANNING_ENABLED`
- **Defaults**: `DEFAULT_FRAME_TYPE`, `DEFAULT_GRID_TYPE`, `DEFAULT_INSIGHTS_RDBMS`, `SAMESITE_COOKIE`, `SCHEDULER_ENDPOINT`

### `x/social.properties` → `/opt/semosshome/social.properties`

OAuth/SSO configuration template. Contains no `<PLACEHOLDER>` sentinels — every value ships blank or with a real default (login toggles default to `false`; e.g. `google_scope`, `ms_scope User.Read`, `*_auto_add true`), and `setSocialProps.sh` fills them by key-append. Every OAuth provider exposes the same uniform key set — `client_id, secret_key, redirect_uri, auth_url, token_url, userinfo_url, scope, jsonPattern, beanProps, auto_add, access_keys_allowed, display_name, groups, group_url, groupJsonPattern, group_string_return, group_string_regex, sanitizeUserResponse, sanitizeGroupResponse`. A blank `{provider}_redirect_uri` is fine: the Monolith login endpoint defaults it to the request's own callback URL. Supports: native login, API user, ADFS, Dropbox, ForgeRock, Generic OIDC, GitHub, GitLab, Google, Jira, Keycloak, LinkedIn, Microsoft (+ Graph API group lookup), Okta, Salesforce, ServiceNow, Siteminder, SurveyMonkey, Twitter, SAML, CAC, Windows user, LinOTP, LDAP. Also contains SMTP configuration.

---

## Runtime env vars → script mapping (selected)

| Env var | Script called | Config file mutated |
|---|---|---|
| `SETSOCIAL=true` | `setSocialProps.sh` | `social.properties` |
| `ENABLE_CORS=<value>` | `setCors.sh` | `web.xml` (uncomments CORS filter) |
| `ENABLE_CSRF=<value>` | `setCSRF.sh` | `web.xml` (uncomments CSRF filter) |
| `REMOTE_SECURITY=true` | `setRemoteSecurity.sh` | `RDF_Map.prop` (security DB SMSS path) |
| `REMOTE_LOCALMASTER=true` | `setRemoteLocalMaster.sh` | `RDF_Map.prop` |
| `CUSTOM_LM_CONNECTION_URL=<url>` | `customLocalMasterEngine.sh` | LocalMaster SMSS file |
| `CUSTOM_SECURITY_CONNECTION_URL=<url>` | `customSecurityEngine.sh` | Security SMSS file |
| `CUSTOM_MODEL_INFERENCE_LOGS_CONNECTION_URL=<url>` | `customModelInferenceLogsEngine.sh` | Inference logs SMSS |
| `CUSTOM_PROMPT_CONNECTION_URL=<url>` | `customPromptEngine.sh` | Prompt DB SMSS |
| `CUSTOM_AUDITLOGS_CONNECTION_URL=<url>` | `customAuditLogsDatabase.sh` | Audit logs SMSS |
| `CUSTOM_COLLABORATION_CONNECTION_URL=<url>` | `customCollaborationDatabase.sh` | Collaboration SMSS (written if missing) |
| `COLLABORATION_DATABASE_ENABLED`, `COLLAB_CLASSIFIER_ENGINE_ID`, `COLLAB_CLASSIFIER_CUTOFFS` | `setCollaborationProperties.sh` | `RDF_Map.prop` |
| `POI_MAX_FILE_COUNT` (entries one Office file can hold, default 5000), `POI_BYTE_ARRAY_MAX_MB` (MB POI reads into memory at once for one part, default 1024, max 2047) | `setPoiLimits.sh` | `RDF_Map.prop` (appended if missing) |
| `WHITE_LIST_DOMAINS=<list>` | `setWhiteListDomains.sh` | `RDF_Map.prop` |
| `BLACK_LIST_DOMAINS=<list>` | `setBlackListDomains.sh` | `RDF_Map.prop` |
| `SENSITIVE_KEYS=<names>` | `setSecrets.sh` | `RDF_Map.prop` |
| `PROJECT_REACTOR_SHARED_PACKAGES=<packages>` | `setChroot.sh` | `RDF_Map.prop` |
| `CHROOT_ENABLE`, `CHROOT_DIR`, `CHROOT_SYMLINK_PATHS`, `SANDBOX_MODE` (also `CHROOT_SANDBOX_MODE`), `SANDBOX_PATH`, `SANDBOX_ENV_ALLOWLIST`, `NAMESPACE_IO_DIR` (also the old name `SANDBOX_IO_DIR`), `NAMESPACE_ALLOW_NETWORK`, `NAMESPACE_SCRUB_ENV`, `NAMESPACE_EXEC_FALLBACK` | `setChroot.sh` | `RDF_Map.prop` |
| `NONO_CLI`, `NONO_ROOT_DIR`, `NONO_IO_DIR`, `NONO_ALLOW_ALL_NETWORK`, `NONO_ALLOW_DOMAINS`, `NONO_SCRUB_ENV`, `NONO_READ_PATHS`, `NONO_PHANTOM_SECRETS`, `NONO_SECRET_PROXY` | `setNono.sh` | `RDF_Map.prop` (appended if missing) |
| `OPENSHELL_CLI`, `OPENSHELL_CLI_HOME`, `OPENSHELL_TEMPLATE`, `OPENSHELL_IMAGE`, `OPENSHELL_POLICY`, `OPENSHELL_PYTHON_BINARY`, `OPENSHELL_EGRESS`, `OPENSHELL_CPU`, `OPENSHELL_MEMORY`, `OPENSHELL_WORKER_PORT`, `OPENSHELL_LABEL`, `OPENSHELL_READY_TIMEOUT_SECONDS`, `OPENSHELL_KEEP_SANDBOX`, `OPENSHELL_IDLE_EXIT_MINUTES`, `OPENSHELL_WORKER_MAX_CLIENTS` | `setOpenShell.sh` | `RDF_Map.prop` (appended if missing) |
| `OPENSHELL_CLIENT_URL`, `OPENSHELL_CLIENT_NAME` (default `sandbox`), `OPENSHELL_CLIENT_CERT_DIR` (default `/mnt/openshell-mtls`, holds `ca.crt`, `tls.crt`, `tls.key`) | `setOpenShell.sh` | registers a remote gateway for the `openshell` CLI under `OPENSHELL_CLI_HOME` (default `/opt/openshell-home` when a URL is set); not `RDF_Map.prop` keys |
| `SESSION_TIMEOUT=<min>` | `setSessionTimeout.sh` | `web.xml` |
| `SESSION_LIMIT=<n>` | `setSessionLimit.sh` | `web.xml` |
| `MONOLITH_COOKIE=<name>` | `setMonolithCookie.sh` | `web.xml` |
| `MONOLITH_COOKIE_PATH=<path>` (optional override; when only `FE_ROUTE` is set, `/` is added if `web.xml` has no path) | `setMonolithCookiePath.sh` | `web.xml` session `cookie-config` |
| `SEMOSS_MAX_POST_SIZE=<bytes>` | `setMaxPostSize.sh` | `server.xml` |
| `FE_ROUTE=<path>` | `updateFEIndexHtml.sh` | SemossWeb `index.html` |
| `SEMOSS_VERSION=<ver>` | (read by `update_latest_dev.sh`) | pins artifact version at build |

---

## Adding a new configuration parameter

1. Add the key with a default value to `x/RDF_Map.prop` (for backend config) or to `x/social.properties` (for auth/social config). For an OAuth-provider key that all providers share, add it to the uniform block for each provider and add one `ENV_SUFFIX:propKey` pair to `OAUTH_KEYS` in `setSocialProps.sh` — no per-provider code needed.
2. Create a new `set<FeatureName>.sh` in `artifacts/scripts/` that uses `sed -i` to replace the value.
3. Wire it into `runCS.sh` and `runConfiguration.sh` with the appropriate env-var guard.
4. If the feature requires toggling XML content in `web.xml`, wrap the relevant XML block in comment sentinels (`<!--FLAG_START ... FLAG_END-->`) and use `sed` on those sentinels in the new script.

---

## Common gotchas

- **`runCS.sh` stops Tomcat first** — if Tomcat is not running when `runCS.sh` is called, the `stop.sh` call will error but execution continues.
- **sed delimiter selection** — scripts use `@`, `#`, or `|` as sed delimiters when values may contain `/`. Never assume a plain `/` delimiter is safe for URL-valued env vars.
- **`OPTIONAL_COOKIES` is called 3× in runCS.sh** — this is a known duplicate; the third call is the effective one. Do not remove the duplicates without testing.
- **`web.xml` is the runtime copy** — scripts mutate `$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml`, not the template in `x/`. Changes to `x/web.xml` only take effect when the image is rebuilt.
- **Version pinning** — set `SEMOSS_VERSION` at build time (`--build-arg SEMOSS_VERSION=x.y.z`) to pin to a specific Monolith release instead of `latest`.
- **`update_latest_prod.sh` vs `update_latest_dev.sh`** — prod variant pulls from the release Maven repo instead of snapshots.
