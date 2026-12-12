# nono sandbox settings (SANDBOX_MODE NONO). Each env var has the name of the RDF_Map.prop key it
# sets. None of these names is one the nono CLI reads from its own environment (NONO_CONFIG,
# NONO_PACKAGES, NONO_TENANT, ...), so keep it that way when adding a key.
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

RDF_MAP=/opt/semosshome/RDF_Map.prop

set_nono_prop() {
    local key="$1"
    local value
    # the value of the env var that key names
    eval "value=\${$key}"
    if [ -z "${value}" ]; then
        return
    fi
    put_prop "$RDF_MAP" "$key" "$value"
}

for key in NONO_CLI NONO_ROOT_DIR NONO_IO_DIR NONO_ALLOW_ALL_NETWORK NONO_ALLOW_DOMAINS NONO_SCRUB_ENV \
    NONO_READ_PATHS NONO_PHANTOM_SECRETS NONO_SECRET_PROXY; do
    set_nono_prop "$key"
done
