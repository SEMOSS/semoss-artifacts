. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${AGENT_SANDBOX_ENABLE}" ];
then echo "No defined agent sandbox enable flag"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_SANDBOX_ENABLE "$AGENT_SANDBOX_ENABLE"
fi

if [ -z "${AGENT_SANDBOX_DEFAULT_READS}" ];
then echo "No defined agent sandbox default reads"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_SANDBOX_DEFAULT_READS "$AGENT_SANDBOX_DEFAULT_READS"
fi

if [ -z "${AGENT_SANDBOX_BLOCK_READS}" ];
then echo "No defined agent sandbox blocked reads"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_SANDBOX_BLOCK_READS "$AGENT_SANDBOX_BLOCK_READS"
fi

if [ -z "${AGENT_SANDBOX_LOOPBACK_NETWORK}" ];
then echo "No defined agent sandbox loopback network"
else
put_prop /opt/semosshome/RDF_Map.prop AGENT_SANDBOX_LOOPBACK_NETWORK "$AGENT_SANDBOX_LOOPBACK_NETWORK"
fi

if [ -z "${CLAUDE_CODE_CLI_PATH}" ];
then echo "No defined Claude Code CLI path"
else
put_prop /opt/semosshome/RDF_Map.prop CLAUDE_CODE_CLI_PATH "$CLAUDE_CODE_CLI_PATH"
fi

if [ -z "${GITHUB_COPILOT_CLI_PATH}" ];
then echo "No defined GitHub Copilot CLI path"
else
put_prop /opt/semosshome/RDF_Map.prop GITHUB_COPILOT_CLI_PATH "$GITHUB_COPILOT_CLI_PATH"
fi
