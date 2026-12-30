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
│   ├── dockerBuilder_scripts/   # Files used only during docker build
│   │   ├── web.xml               # Tomcat's conf/web.xml (installed by Dockerfile.tomcat)
│   │   ├── server.xml            # Tomcat's conf/server.xml (installed by Dockerfile.tomcat)
│   │   ├── context-*.xml         # Tomcat's conf/context.xml, with or without link (picked by config.sh)
│   │   ├── config.sh             # Picks the context.xml for the OS
│   │   ├── install_java.sh       # Installs the Zulu JDK (Dockerfile.tomcat)
│   │   ├── install_Playwright_linux_dependencies.sh / playwright-pom.xml   # Playwright deps (Ubuntu images)
│   │   └── download_license_jars.sh
│   ├── home/pom.xml      # Maven: downloads + unpacks semosshome tar.gz → /opt/semosshome
│   ├── war/pom.xml       # Maven: downloads + unpacks Monolith WAR → $TOMCAT_HOME/webapps/Monolith
│   ├── web/pom.xml       # Maven: downloads + unpacks SemossWeb → $TOMCAT_HOME/webapps/SemossWeb
│   └── lib/pom.xml       # Maven: downloads + unpacks Monolith lib JARs → $TOMCAT_HOME/webapps/Monolith
├── x/
│   ├── web.xml           # Canonical Monolith web.xml (deployed to WEB-INF/ at build time)
│   ├── RDF_Map.prop      # Core SEMOSS runtime config (engine watchers, data paths, feature flags)
│   ├── social.properties # OAuth/SSO provider config template (filled by setSocialProps.sh)
│   └── log4j2.xml        # Logging config
└── settings/
    └── settings.xml      # Maven settings for pulling from SEMOSS's Maven repo (Sonatype)
```

---

## How the Docker image is built

The production Dockerfiles live in the Semoss repo under `docker/`: `Dockerfile.ubuntu22.04`, `.ubuntu24.04`, `.ubuntu26.04`, `.ubi8`, `.ubi9`, `.al2023` and `.nvidia.cuda.12.5.1.ubuntu22.04`. Each has a `tomcat_builder` stage that copies Java, Tomcat and Maven from the `quay.io/semoss/tomcat-builder` image (built by `Dockerfile.tomcat`), then the two stages below. `Dockerfile.al2023` also has a `fakechroot_builder` stage.

### Stage: `mavenpuller`

```dockerfile
RUN cd /opt && git clone https://github.com/SEMOSS/semoss-artifacts \
    && chmod 777 /opt/semoss-artifacts/artifacts/scripts/*.sh \
    && /opt/semoss-artifacts/artifacts/scripts/update_latest_dev.sh
```

`update_latest_dev.sh` does:
1. Queries `oss.sonatype.org` for the latest published `org.semoss:monolith` version (or uses `$SEMOSS_VERSION` env var to pin a specific version). With `SEMOSS_FIPS=true` (a Dockerfile build arg) or `--fips`, the Monolith libraries come from the `libraries-fips` classifier.
2. Runs `mvn clean install` in each of `artifacts/home/`, `artifacts/web/`, `artifacts/war/`, `artifacts/lib/` through `maven_unpack` from `mavenUnpack.sh`, which tries each one 3 times. Each POM uses the Maven dependency plugin to download and unpack the corresponding Maven artifact.
3. Checks the unpacked artifacts with `require_path`: the war has `WEB-INF/classes` and the Semoss jar, and the libraries tarball has its jars. A download that fails all 3 tries, or a missing file, ends the script with exit code 1 before it removes anything: the Docker build fails, and in a running container the installed version stays in place. The other `update_latest_*.sh` scripts download and check through the same helpers before they replace anything.
4. Removes the installed version (everything in `/opt/semosshome` except `db`, and both webapps) and copies the unpacked artifacts to their destinations:
   - `artifacts/home/semoss-*/` → `/opt/semosshome`
   - `artifacts/web/semoss-*/`  → `$TOMCAT_HOME/webapps/SemossWeb`
   - `artifacts/war/monolith-*/` → `$TOMCAT_HOME/webapps/Monolith`
   - `artifacts/lib/monolith-*/` → `$TOMCAT_HOME/webapps/Monolith`
5. Copies config templates from `x/` to their live locations:
   - `x/RDF_Map.prop`     → `/opt/semosshome/RDF_Map.prop`
   - `x/social.properties`→ `/opt/semosshome/social.properties`
   - `x/log4j2.xml`       → `/opt/semosshome/log4j2.xml`
   - `x/web.xml`          → `$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml`

### Stage: `final`

The final image copies `/opt` from the `mavenpuller` stage, installs Python/system deps, bakes the chroot template with `build_chroot_template.sh`, and sets:
```dockerfile
ENV PATH=$VIRTUAL_ENV/bin:$PATH:...:$JAVA_HOME/bin:/opt/semoss-artifacts/artifacts/scripts
WORKDIR /opt/semoss-artifacts/artifacts/scripts
CMD ["bash", "-c", "exec $TOMCAT_HOME/bin/start.sh"]
```

`Dockerfile.tomcat` builds the `quay.io/semoss/tomcat-builder` base image. It clones semoss-artifacts into `/tmp/`, installs Java with `install_java.sh`, installs Tomcat with `dockerBuilder_scripts/web.xml` and `server.xml` as its `conf/web.xml` and `conf/server.xml`, runs `config.sh` for `conf/context.xml`, and writes `bin/start.sh` (`exec catalina.sh run`), which the production images run as their CMD.

---

## Runtime: how containers start

The default CMD for Ubuntu/UBI images starts Tomcat directly. For deployments that need env-var-driven configuration (i.e., almost all production deployments), the container entrypoint is overridden to call one of these scripts:

### `runCS.sh`: primary production entrypoint

Sources `runConfiguration.sh`, starts `downloadLocationDatabase.sh` in the background, then starts Tomcat (`start.sh`).

### `runConfiguration.sh`: the configuration steps

1. Resolves `$TOMCAT_HOME` (if the env var is not set, discovers the highest-versioned `/opt/apache-tomcat-*` directory).
2. Stops Tomcat (`stop.sh`).
3. Reads env vars and conditionally calls `set*.sh` / `custom*.sh` scripts to mutate config files in place.
4. Calls a fixed set of "always run" scripts unconditionally at the end (e.g., `setModelInferenceLogsEnabled.sh`, `setScheduler.sh`, `setSecrets.sh`, `setR.sh`, `setPy.sh`, etc.).

Run it on its own to apply the configuration without starting Tomcat.

`run.sh` is the minimal entrypoint: resolves `$TOMCAT_HOME` and runs `catalina.sh run` foreground with no configuration step.

---

## Config injection: the sed pattern

Every `set*.sh` script edits a live config file in place. In `RDF_Map.prop`, `social.properties` and the smss files it calls `put_prop FILE KEY VALUE` from `propValue.sh`, which finds the setting by its whole key, updates that line and escapes the value so SEMOSS reads back exactly what was set. The scripts only update lines that are there: every key a script sets has a line in its template (`x/RDF_Map.prop`, `x/social.properties`, or the smss files and `quartz.properties` that semosshome ships), and `put_prop` logs `KEY not set` for a file without that line. `setQuartzProps.sh` sets `quartz.properties` by whole key the same way. In `web.xml` and the other Tomcat and front end files a script finds the comment markers or `param-name` around a setting, and passes any value it writes through `xml_value` (XML files), `js_value` (a quoted JavaScript string), `json_value` (the JSON in the front end's `semoss-env` tag) or `sed_value` (text written as code, such as the `OPTIONAL_COOKIES` JS expression). Each run writes every env var that is set, so a volume-mounted `RDF_Map.prop`, `social.properties` or smss file that kept values from an earlier run takes the current values; an env var that is not set leaves the file's value in place. Every `social.properties` value ships blank or with a real default (login toggles default to `false`):
```bash
# smss, RDF_Map.prop and social.properties: put_prop from propValue.sh
put_prop /opt/semosshome/db/security.smss DATABASE "$CUSTOM_SECURITY_DATABASE"
# social.properties: the set_prop wrapper in setSocialProps.sh calls put_prop
set_prop native_login "$ENABLE_NATIVE"
# web.xml: delete the comment markers around an optional filter
sed -i '/<!--CORS_FILTER_FLAG/d' $TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml
# web.xml: a value in a sed replacement goes through xml_value from propValue.sh
sed -i "/<param-name>cors.allowed.origins<\/param-name>/,/<\/param-value>/ s#<param-value>.*</param-value>#<param-value>$(xml_value "$CORS_ALLOWED_ORIGINS")</param-value>#" $TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml
```

**OAuth provider loop**: in `setSocialProps.sh` the OAuth/SSO providers (`adfs dropbox forgerock generic github gitlab google jira keycloak linkedin ms okta salesforce servicenow siteminder surveymonkey twitter`) all share the same uniform key set, so they are filled by a single loop rather than a copy/pasted block each. Env vars are read as `${PROVIDER}_${SUFFIX}` (e.g. `GOOGLE_CLIENT_ID`, `OKTA_JSON`, `MS_GROUP_URL`) and applied via the `set_prop` helper, which calls `put_prop`, so secrets, URLs, scopes and regexes are written verbatim. Each provider's `{provider}_login` toggle defaults to `false` and takes the value of `ENABLE_{PROVIDER}` whenever it is set, `true` or `false`. To add a provider: add its prefix to `OAUTH_PROVIDERS` and a matching key block in `x/social.properties`. To add a shared key across all providers: add one `ENV_SUFFIX:propKey` pair to `OAUTH_KEYS`. Provider-specific keys (`dropbox_role`, `ms_authority/tenant`, `ms_graphapi_*`, `servicenow_instance_url`, `siteminder_tenant`) and non-OAuth logins (native, api_user, cac, saml, windows_user, linotp, ldap, smtp) are handled outside the loop. CAC, SAML and Windows user logins toggle with `ENABLE_{CAC|SAML|WINDOWS_USER}`; SAML attribute mappings come from `SAML_{ID|NAME|EMAIL|USERNAME|GROUPS|PROVIDER}`.

Scripts that target `web.xml` mutate `$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml`. Scripts that target RDF_Map mutate `/opt/semosshome/RDF_Map.prop`.

**Quartz tuning**: `setQuartzProps.sh` sets keys in `/opt/semosshome/quartz.properties`, the file semosshome ships. It covers the thread pool, job store class, table prefix, `useProperties` and the `myDS` pool size and validation query. SEMOSS sets the scheduler connection (driver, URL, user, password), the driver delegate and clustering at startup from the scheduler smss and `SEMOSS_SCHEDULER_IS_CLUSTER`, so the script leaves those keys alone.

---

## Key config files

### `x/web.xml` → `$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml`

The canonical Servlet deployment descriptor for Monolith. Contains:
- Filter chain: `SetCharacterEncoding` → `HeaderSecurityFilter` → `StartUpSuccessFilter` → `NoUserExistsFilter` → `SessionCounterExceededFilter` → `MemoryCheckFilter` → `ShareSessionFilter` → `ApiUserLoginFilter` → `UserAccessKeyFilter` → `CodeAssistantFilter` → `OpenAIFilter` → `SchedulerFilter` → `NoUserInSessionFilter` → `AccountLockedFilter` → `AdminStartupFilter` → `PublicHomeCheckFilter`
- **Commented-out** optional filters (toggled by `set*.sh` at runtime): CSRF (`<!--CSRF_FILTER_FLAG_START...END-->`), CORS (`<!--CORS_FILTER_FLAG...END-->`), the SAML filters IdpSamlFilter (`<!--IDP_SSO_FILTER_FLAG_START...END-->`) and SpSamlFilter (`<!--SP_SSO_FILTER_FLAG_START...END-->`), CAC/PIV/Waffle and UserExists. The comment delimiters are the sed targets
- Servlet mappings: `MainApplication` (`/api/*`), `GitHubApplication` (`/github/*`), `MicrosoftGraphApplication` (`/msgraph/*`), `HealthApplication` (`/health/*`), `AdminApplication` (`/adminconfig/*`), `SamlVerifierServlet` (`/saml/config/fedletapplication`)
- Context params: log4j configuration and the logout page (`use-logout-page`, `custom-logout-url`)

### `x/RDF_Map.prop` → `/opt/semosshome/RDF_Map.prop`

Core SEMOSS backend config. Key sections:
- **Engine watchers**: `SMSSWebWatcher` (databases), `SMSSStorageWatcher`, `SMSSModelWatcher`, `SMSSVectorWatcher`, `SMSSFunctionWatcher`, `SMSSGuardrailWatcher`, `ProjectWatcher` — each defines a directory under `/opt/semosshome/` to scan for `.smss` files
- **Paths**: `BaseFolder`, `SOCIAL`, `ADDITIONAL_REACTORS`, `EMAIL_TEMPLATES`, `INSIGHT_CACHE_DIR`
- **Python/R runtime**: `USE_PYTHON`, `PYTHONHOME`, `PY_SERVER_USER`; `USE_R`, `R_MEM_LIMIT`, `IS_USER_RSERVE`, `RSERVE_CONNECTION_POOL_SIZE`
- **Sandbox**: `CHROOT_ENABLE` (jail on/off), `SANDBOX_MODE` (`FAKECHROOT`, `NAMESPACE`, `NONO` or `OPENSHELL`), `SANDBOX_*`, `NAMESPACE_*` and the `NONO_*` and `OPENSHELL_*` blocks. Every key per sandbox with its default is in the Semoss repo at `docs/deployment/sandbox_settings_reference.md`
- **Feature flags**: `MODEL_INFERENCE_LOGS_ENABLED`, `CHROOT_ENABLE`, `USER_TRACKING_ENABLED`, `PLAYWRIGHT_EXPORT`, `SECRET_STORE_ENABLED`, `VIRUS_SCANNING_ENABLED`
- **Defaults**: `DEFAULT_FRAME_TYPE`, `DEFAULT_GRID_TYPE`, `DEFAULT_INSIGHTS_RDBMS`, `SAMESITE_COOKIE`, `SCHEDULER_ENDPOINT`

### `x/social.properties` → `/opt/semosshome/social.properties`

OAuth/SSO configuration template. Contains no `<PLACEHOLDER>` sentinels: every value ships blank or with a real default (login toggles default to `false`; e.g. `google_scope`, `ms_scope User.Read`, `*_auto_add true`), and `setSocialProps.sh` sets them by key. Every OAuth provider exposes the same uniform key set: `client_id, secret_key, redirect_uri, auth_url, token_url, userinfo_url, scope, jsonPattern, beanProps, auto_add, access_keys_allowed, display_name, groups, group_url, groupJsonPattern, group_string_return, group_string_regex, sanitizeUserResponse, sanitizeGroupResponse`. A blank `{provider}_redirect_uri` is fine: the Monolith login endpoint defaults it to the request's own callback URL. Supports: native login, API user, ADFS, Dropbox, ForgeRock, Generic OIDC, GitHub, GitLab, Google, Jira, Keycloak, LinkedIn, Microsoft (+ Graph API group lookup), Okta, Salesforce, ServiceNow, Siteminder, SurveyMonkey, Twitter, SAML, CAC, Windows user, LinOTP, LDAP. Also contains SMTP configuration.

---

## Runtime env vars → script mapping (selected)

| Env var | Script called | Config file mutated |
|---|---|---|
| `SETSOCIAL=true` | `setSocialProps.sh` | `social.properties` |
| `SETQUARTZ=true` with `QRTZ_THREADPOOL_CLASS`, `QRTZ_THREADPOOL_COUNT`, `QRTZ_JOBSTORE_CLASS`, `QRTZ_JOBSTORE_PREFIX`, `QRTZ_JOBSTORE_USEPROPERTIES`, `QRTZ_MYDS_CONNECTIONS`, `QRTZ_MYDS_VALIDATION` | `setQuartzProps.sh` | `quartz.properties` |
| `ENABLE_CORS=true`, with `CORS_ALLOWED_ORIGINS`, `CORS_SUPPORT_CREDENTIALS` | `setCors.sh` | `web.xml` (uncomments the CORS filter, sets its allowed origins and credentials) |
| `ENABLE_CSRF=true` | `setCSRF.sh` | `web.xml` (uncomments CSRF filter) |
| `USER_EXISTS_FILTER=true` | `setUserExistsFilter.sh` | `web.xml` (uncomments the UserExistsFilter) |
| `SAML_FILTER=sp`, `idp` or `none`, with `SAML_FILTER_COOKIE_DOMAIN` | `setSamlFilter.sh` | `web.xml` (sends everyone who is not signed in to SAML: `sp` turns on SpSamlFilter, where SEMOSS sends the login request, `idp` turns on IdpSamlFilter, where the identity provider starts the login through its `idpssoinit` endpoint; the other one goes off, and `none` turns both off. `SAML_FILTER_COOKIE_DOMAIN` sets both filters' `customDomain`, a parent domain whose subdomains share one session cookie) |
| `VIRUS_SCANNING_ENABLED`, `VIRUS_SCANNING_METHOD`, `CLAMAV_SCANNING_ADDRESS`, `CLAMAV_SCANNING_PORT`, `CLAMAV_SCANNING_FS`, `VIRUSTOTAL_API_KEY`, `VIRUSTOTAL_USE_CERT` | `setVirusScanning.sh` | `RDF_Map.prop` |
| `OPTIONAL_COOKIES=<list>` | `setOptionalCookies.sh` | SemossWeb `packages/legacy/app.constants.js` |
| `CUSTOM_LM_CONNECTION_URL=<url>` | `customLocalMasterEngine.sh` | LocalMaster SMSS file |
| `CUSTOM_SECURITY_CONNECTION_URL=<url>` | `customSecurityEngine.sh` | Security SMSS file |
| `CUSTOM_MODEL_INFERENCE_LOGS_CONNECTION_URL=<url>` | `customModelInferenceLogsEngine.sh` | Inference logs SMSS |
| `CUSTOM_PROMPT_CONNECTION_URL=<url>` | `customPromptEngine.sh` | Prompt DB SMSS |
| `CUSTOM_AUDITLOGS_CONNECTION_URL=<url>` | `customAuditLogsDatabase.sh` | Audit logs SMSS |
| `CUSTOM_COLLABORATION_CONNECTION_URL=<url>` | `customCollaborationDatabase.sh` | Collaboration SMSS |
| `COLLABORATION_DATABASE_ENABLED`, `COLLAB_CLASSIFIER_ENGINE_ID`, `COLLAB_CLASSIFIER_CUTOFFS` | `setCollaborationProperties.sh` | `RDF_Map.prop` |
| `USER_TRACKING_ENABLED=true` | `setUserTracking.sh`, `downloadLocationDatabase.sh` | `RDF_Map.prop`, and `/opt/semosshome/GeoIp2Artifacts/GeoLite2-City.mmdb`: the current DB-IP City Lite database from `https://download.db-ip.com`, which gives user tracking the country, state and city of a login. It downloads in the background while Tomcat starts. A database that is mounted there is used as it is, also without internet access |
| `POI_MAX_FILE_COUNT` (entries one Office file can hold, default 5000), `POI_BYTE_ARRAY_MAX_MB` (MB POI reads into memory at once for one part, default 1024, max 2047) | `setPoiLimits.sh` | `RDF_Map.prop` |
| `FILE_TRANSFER_LIMIT=<MB>` (also the old name `FILE_UPLOAD_LIMIT`) | `setFileUploadLimit.sh` | `RDF_Map.prop` |
| `WHITE_LIST_DOMAINS=<list>` | `setWhiteListDomains.sh` | `RDF_Map.prop` |
| `BLACK_LIST_DOMAINS=<list>` | `setBlackListDomains.sh` | `RDF_Map.prop` |
| `SENSITIVE_KEYS=<names>` | `setSecrets.sh` | `RDF_Map.prop` |
| `PROJECT_REACTOR_SHARED_PACKAGES=<packages>` | `setChroot.sh` | `RDF_Map.prop` |
| `MVN_HOME=<path>` | `setMVNHome.sh` | `RDF_Map.prop` (`MVN_HOME`) |
| `CUSTOM_M2=<path>` | `setM2Home.sh` | `RDF_Map.prop` (`REPO_HOME`), Maven `conf/settings.xml` (`localRepository`) |
| `CHROOT_ENABLE`, `CHROOT_DIR`, `CHROOT_SYMLINK_PATHS`, `SANDBOX_MODE` (also `CHROOT_SANDBOX_MODE`), `SANDBOX_PATH`, `SANDBOX_ENV_ALLOWLIST`, `NAMESPACE_IO_DIR` (also the old name `SANDBOX_IO_DIR`), `NAMESPACE_ALLOW_NETWORK`, `NAMESPACE_SCRUB_ENV`, `NAMESPACE_EXEC_FALLBACK` | `setChroot.sh` | `RDF_Map.prop` |
| `NONO_CLI`, `NONO_ROOT_DIR`, `NONO_IO_DIR`, `NONO_ALLOW_ALL_NETWORK`, `NONO_ALLOW_DOMAINS`, `NONO_SCRUB_ENV`, `NONO_READ_PATHS`, `NONO_PHANTOM_SECRETS`, `NONO_SECRET_PROXY` | `setNono.sh` | `RDF_Map.prop` |
| `OPENSHELL_CLI`, `OPENSHELL_CLI_HOME`, `OPENSHELL_TEMPLATE`, `OPENSHELL_IMAGE`, `OPENSHELL_POLICY`, `OPENSHELL_PYTHON_BINARY`, `OPENSHELL_EGRESS`, `OPENSHELL_CPU`, `OPENSHELL_MEMORY`, `OPENSHELL_WORKER_PORT`, `OPENSHELL_LABEL`, `OPENSHELL_READY_TIMEOUT_SECONDS`, `OPENSHELL_KEEP_SANDBOX`, `OPENSHELL_IDLE_EXIT_MINUTES`, `OPENSHELL_WORKER_MAX_CLIENTS` | `setOpenShell.sh` | `RDF_Map.prop` |
| `OPENSHELL_CLIENT_URL`, `OPENSHELL_CLIENT_NAME` (default `sandbox`), `OPENSHELL_CLIENT_CERT_DIR` (default `/mnt/openshell-mtls`, holds `ca.crt`, `tls.crt`, `tls.key`) | `setOpenShell.sh` | registers a remote gateway for the `openshell` CLI under `OPENSHELL_CLI_HOME` (default `/opt/openshell-home` when a URL is set); not `RDF_Map.prop` keys |
| `SESSION_TIMEOUT=<min>` | `setSessionTimeout.sh` | `web.xml` |
| `SESSION_LIMIT=<n>` | `setSessionLimit.sh` | `web.xml` |
| `MONOLITH_COOKIE=<name>` | `setMonolithCookie.sh` | `web.xml` |
| `MONOLITH_COOKIE_PATH=<path>` (optional override; when only `FE_ROUTE` is set, `/` is added if `web.xml` has no path) | `setMonolithCookiePath.sh` | `web.xml` session `cookie-config` |
| `SEMOSS_MAX_POST_SIZE=<bytes>` | `setMaxPostSize.sh` | `server.xml` |
| `SEMOSS_MAX_HEADER_SIZE=<bytes>` (default `32768` baked into `server.xml`; Tomcat's own default is 8192) | `setMaxHeaderSize.sh` | `server.xml` connector `maxHttpHeaderSize` |
| `FE_ROUTE=<path>` | `updateFEIndexHtml.sh` | SemossWeb `packages/*/dist/index.html` except `legacy` (the `MODULE` in the `semoss-env` tag) |
| `SEMOSS_VERSION=<ver>` | (read by `update_latest_dev.sh`) | pins artifact version at build |
| `SEMOSS_FIPS=true` | (read by `update_latest_dev.sh`) | pulls the `libraries-fips` Monolith libraries at build |

---

## Adding a new configuration parameter

1. Add the key with a default value to `x/RDF_Map.prop` (for backend config) or to `x/social.properties` (for auth/social config); the scripts only update keys that are already in the file. For an OAuth-provider key that all providers share, add it to the uniform block for each provider and add one `ENV_SUFFIX:propKey` pair to `OAUTH_KEYS` in `setSocialProps.sh`; no per-provider code is needed.
2. Create a new `set<FeatureName>.sh` in `artifacts/scripts/` that sources `propValue.sh` and calls `put_prop /opt/semosshome/RDF_Map.prop KEY "$VAR"` for a properties file, or `sed -i` with `$(xml_value "$VAR")` (XML) or `$(js_value "$VAR")` (a quoted JavaScript string) in the replacement for a Tomcat or front end file. Write it to run the same under `sh` and `bash`, since `sh` is dash on the Ubuntu images: test with `[ "$VAR" = "true" ]`, and use no `[[ ]]`, `==`, arrays, `${!VAR}` or `source`.
3. Wire it into `runConfiguration.sh` with the appropriate env-var guard.
4. If the feature requires toggling XML content in `web.xml`, wrap the relevant XML block in comment sentinels (`<!--FLAG_START ... FLAG_END-->`) and use `sed` on those sentinels in the new script.

---

## Common gotchas

- **`runConfiguration.sh` stops Tomcat first**: if Tomcat is not running when it is called, the `stop.sh` call will error but execution continues.
- **Properties files go through `put_prop`**: a hand-written `sed -i "s@DATABASE.*@...@"` also rewrites the `DATABASE_ZONEID` line, and Java drops a backslash that is not doubled. `put_prop` matches only the line whose key is exactly `DATABASE` and escapes the value for both sed and Java.
- **sed delimiter selection**: `sed_value` escapes `\`, `&` and the delimiters `@ | : # /`, so a value passed through it, or through `xml_value`, `js_value` or `json_value`, which call it, is safe with any of them, including URL-valued env vars.
- **XML values need entities**: a raw `&` or `<` in `web.xml` or `server.xml` makes the file unparseable and Monolith fails to deploy, so XML values go through `xml_value`, which writes `&amp;`, `&lt;`, `&gt;`, `&quot;` and `&apos;`.
- **`OPTIONAL_COOKIES` is checked 4 times in runConfiguration.sh**: each check runs `setOptionalCookies.sh`, which writes the same value into SemossWeb's `app.constants.js`, so the result is the same as one run.
- **`web.xml` is the runtime copy** — scripts mutate `$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml`, not the template in `x/`. Changes to `x/web.xml` only take effect when the image is rebuilt.
- **Version pinning** — set `SEMOSS_VERSION` at build time (`--build-arg SEMOSS_VERSION=x.y.z`) to pin to a specific Monolith release instead of `latest`.
- **`update_latest_prod.sh` vs `update_latest_dev.sh`** — prod variant pulls from the release Maven repo instead of snapshots.
