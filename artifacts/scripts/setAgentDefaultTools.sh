. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${AGENT_DEFAULT_TOOLS_MCP_PROJECT_ID}" ];
then echo "No default agent tools MCP project id defined"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_DEFAULT_TOOLS_MCP_PROJECT_ID "$AGENT_DEFAULT_TOOLS_MCP_PROJECT_ID"
fi

if [ -z "${AGENT_DEFAULT_TOOLS_ENABLE_BASH}" ];
then echo "No default agent tools bash setting defined"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_DEFAULT_TOOLS_ENABLE_BASH "$AGENT_DEFAULT_TOOLS_ENABLE_BASH"
fi
