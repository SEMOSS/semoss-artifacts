#!/bin/bash
# logging settings in RDF_Map.prop; each key only changes when its env var is set
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

RDF=/opt/semosshome/RDF_Map.prop

# true sends the Python process's stdout/stderr to the SEMOSS log instead of its console file
if [ -n "${PY_LOG_CAPTURE_ENABLED}" ];
then
  echo "Setting PY_LOG_CAPTURE_ENABLED"
  put_prop "$RDF" PY_LOG_CAPTURE_ENABLED "$PY_LOG_CAPTURE_ENABLED"
fi

# a secret: set it from semoss-secrets
if [ -n "${LOG_HASH_SALT}" ];
then
  echo "Setting LOG_HASH_SALT"
  put_prop "$RDF" LOG_HASH_SALT "$LOG_HASH_SALT"
fi
