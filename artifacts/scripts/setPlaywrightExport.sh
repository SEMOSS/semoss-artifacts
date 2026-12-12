#!/bin/bash
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -n "$PLAYWRIGHT_EXPORT" ]; then
    put_prop /opt/semosshome/RDF_Map.prop PLAYWRIGHT_EXPORT "$PLAYWRIGHT_EXPORT"
fi
