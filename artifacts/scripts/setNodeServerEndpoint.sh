#!/bin/bash
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -n "$NODE_SERVER_ENDPOINT" ]; then
    put_prop /opt/semosshome/RDF_Map.prop NODE_SERVER_ENDPOINT "$NODE_SERVER_ENDPOINT"
fi
