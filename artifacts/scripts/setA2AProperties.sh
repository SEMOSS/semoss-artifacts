. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${A2A_ENABLED}" ];
then echo "No A2A enabled setting defined"
else
put_prop /opt/semosshome/RDF_Map.prop A2A_ENABLED "$A2A_ENABLED"
fi

if [ -z "${A2A_AGENT_CARD_BASE_URL}" ];
then echo "No A2A agent card base URL defined"
else
put_prop /opt/semosshome/RDF_Map.prop A2A_AGENT_CARD_BASE_URL "$A2A_AGENT_CARD_BASE_URL"
fi

if [ -z "${A2A_DEFAULT_MODEL_ID}" ];
then echo "No A2A default model id defined"
else
put_prop /opt/semosshome/RDF_Map.prop A2A_DEFAULT_MODEL_ID "$A2A_DEFAULT_MODEL_ID"
fi
