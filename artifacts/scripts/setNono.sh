# nono sandbox settings (SANDBOX_MODE NONO). Each env var has the name of the RDF_Map.prop key it
# sets. A key the template lacks is appended instead of silently ignored. None of these names is
# one the nono CLI reads from its own environment (NONO_CONFIG, NONO_PACKAGES, NONO_TENANT, ...),
# so keep it that way when adding a key.
RDF_MAP=/opt/semosshome/RDF_Map.prop

set_nono_prop() {
    local key="$1"
    local value="${!key}"
    if [[ -z "${value}" ]]; then
        return
    fi
    # & @ and \ are special in the sed replacement
    local escaped
    escaped=$(printf '%s' "$value" | sed -e 's/[\\&@]/\\&/g')
    if grep -q "^${key}\([[:space:]]\|\$\)" "$RDF_MAP"; then
        sed -i "s@^${key}\([[:space:]].*\)\?\$@${key}\t${escaped}@" "$RDF_MAP"
    else
        printf '%s\t%s\n' "$key" "$value" >> "$RDF_MAP"
    fi
}

for key in NONO_CLI NONO_ROOT_DIR NONO_IO_DIR NONO_ALLOW_ALL_NETWORK NONO_ALLOW_DOMAINS NONO_SCRUB_ENV \
    NONO_READ_PATHS NONO_PHANTOM_SECRETS NONO_SECRET_PROXY; do
    set_nono_prop "$key"
done
