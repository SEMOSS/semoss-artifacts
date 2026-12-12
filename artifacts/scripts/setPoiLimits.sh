#!/bin/bash
# Apache POI limits for the Office files (xlsx, docx, pptx) SEMOSS opens. Each env var has the name of the
# RDF_Map.prop key it sets and only changes it when set.
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

RDF=/opt/semosshome/RDF_Map.prop

KEYS="
  POI_MAX_FILE_COUNT
  POI_BYTE_ARRAY_MAX_MB
"

for KEY in $KEYS; do
  # the value of the env var that KEY names
  eval "VALUE=\${$KEY}"
  if [ -n "$VALUE" ]; then
    echo "Setting $KEY to $VALUE"
    put_prop "$RDF" "$KEY" "$VALUE"
  fi
done
