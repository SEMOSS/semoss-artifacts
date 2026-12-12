#!/bin/bash
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${SCHEDULER_FORCE_DISABLE}" ]; then 
     echo "No custom scheduler force disable"
else 
    put_prop /opt/semosshome/RDF_Map.prop SCHEDULER_FORCE_DISABLE "$SCHEDULER_FORCE_DISABLE"
fi
if [ -z "${SCHEDULER_ENDPOINT}" ]; then 
    echo "No custom scheduler url defined" 
else 
    put_prop /opt/semosshome/RDF_Map.prop SCHEDULER_ENDPOINT "$SCHEDULER_ENDPOINT"
fi

if [ -z "${SCHEDULER_KEYSTORE_PASSWORD}" ]; then 
     echo "No custom scheduler keystore password"
else 
    put_prop /opt/semosshome/RDF_Map.prop SCHEDULER_KEYSTORE_PASSWORD "$SCHEDULER_KEYSTORE_PASSWORD"
fi
if [ -z "${SCHEDULER_CERTIFICATE_PASSWORD}" ]; then 
     echo "No custom scheduler cert password"
else 
    put_prop /opt/semosshome/RDF_Map.prop SCHEDULER_CERTIFICATE_PASSWORD "$SCHEDULER_CERTIFICATE_PASSWORD"
fi

if [ -z "${SCHEDULER_KEYSTORE}" ]; then 
     echo "No custom scheduler keystore"
else 
    # the whole key, so the SCHEDULER_KEYSTORE_PASSWORD line keeps its own value
    put_prop /opt/semosshome/RDF_Map.prop SCHEDULER_KEYSTORE "$SCHEDULER_KEYSTORE"
fi

