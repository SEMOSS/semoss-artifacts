. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${ROOM_MESSAGE_STORE_LOCK_TTL_MS}" ];
then echo "No room message store lock ttl defined"
else
put_prop /opt/semosshome/RDF_Map.prop ROOM_MESSAGE_STORE_LOCK_TTL_MS "$ROOM_MESSAGE_STORE_LOCK_TTL_MS"
fi

if [ -z "${ROOM_MESSAGE_STORE_LOCK_WAIT_MS}" ];
then echo "No room message store lock wait defined"
else
put_prop /opt/semosshome/RDF_Map.prop ROOM_MESSAGE_STORE_LOCK_WAIT_MS "$ROOM_MESSAGE_STORE_LOCK_WAIT_MS"
fi

if [ -z "${ROOM_MESSAGE_REDIS_TTL_HOURS}" ];
then echo "No room message redis ttl defined"
else
put_prop /opt/semosshome/RDF_Map.prop ROOM_MESSAGE_REDIS_TTL_HOURS "$ROOM_MESSAGE_REDIS_TTL_HOURS"
fi

if [ -z "${AGENT_RUN_QUEUE_ENABLED}" ];
then echo "No agent run queue enabled override defined"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_RUN_QUEUE_ENABLED "$AGENT_RUN_QUEUE_ENABLED"
fi

if [ -z "${AGENT_RUN_ACTIVE_TTL_MS}" ];
then echo "No agent run active ttl defined"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_RUN_ACTIVE_TTL_MS "$AGENT_RUN_ACTIVE_TTL_MS"
fi

if [ -z "${AGENT_RUN_WAIT_TIMEOUT_MS}" ];
then echo "No agent run wait timeout defined"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_RUN_WAIT_TIMEOUT_MS "$AGENT_RUN_WAIT_TIMEOUT_MS"
fi
