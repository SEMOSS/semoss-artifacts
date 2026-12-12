. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${REDIS_ENABLED}" ];
then echo "No Redis enabled setting defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_ENABLED "$REDIS_ENABLED"
fi

if [ -z "${REDIS_HOST}" ];
then echo "No Redis host defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_HOST "$REDIS_HOST"
fi

if [ -z "${REDIS_PORT}" ];
then echo "No Redis port defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_PORT "$REDIS_PORT"
fi

if [ -z "${REDIS_PASSWORD}" ];
then echo "No Redis password defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_PASSWORD "$REDIS_PASSWORD"
fi

if [ -z "${REDIS_TIMEOUT_MS}" ];
then echo "No Redis timeout defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_TIMEOUT_MS "$REDIS_TIMEOUT_MS"
fi

if [ -z "${REDIS_POOL_MAX_TOTAL}" ];
then echo "No Redis pool max total defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_POOL_MAX_TOTAL "$REDIS_POOL_MAX_TOTAL"
fi

if [ -z "${REDIS_POOL_MAX_IDLE}" ];
then echo "No Redis pool max idle defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_POOL_MAX_IDLE "$REDIS_POOL_MAX_IDLE"
fi

if [ -z "${REDIS_POOL_MIN_IDLE}" ];
then echo "No Redis pool min idle defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_POOL_MIN_IDLE "$REDIS_POOL_MIN_IDLE"
fi

if [ -z "${REDIS_SENTINEL_ENABLED}" ];
then echo "No Redis sentinel enabled setting defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_SENTINEL_ENABLED "$REDIS_SENTINEL_ENABLED"
fi

if [ -z "${REDIS_MASTER_NAME}" ];
then echo "No Redis master name defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_MASTER_NAME "$REDIS_MASTER_NAME"
fi

if [ -z "${REDIS_SENTINEL_NODES}" ];
then echo "No Redis sentinel nodes defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_SENTINEL_NODES "$REDIS_SENTINEL_NODES"
fi

if [ -z "${REDIS_SENTINEL_PASSWORD}" ];
then echo "No Redis sentinel password defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_SENTINEL_PASSWORD "$REDIS_SENTINEL_PASSWORD"
fi

if [ -z "${REDIS_CLUSTER_ENABLED}" ];
then echo "No Redis cluster enabled setting defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_CLUSTER_ENABLED "$REDIS_CLUSTER_ENABLED"
fi

if [ -z "${REDIS_CLUSTER_NODES}" ];
then echo "No Redis cluster nodes defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_CLUSTER_NODES "$REDIS_CLUSTER_NODES"
fi

if [ -z "${REDIS_CLUSTER_MAX_ATTEMPTS}" ];
then echo "No Redis cluster max attempts defined"
else
put_prop /opt/semosshome/RDF_Map.prop REDIS_CLUSTER_MAX_ATTEMPTS "$REDIS_CLUSTER_MAX_ATTEMPTS"
fi
