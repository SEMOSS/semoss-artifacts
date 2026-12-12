. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/PromptDatabase.smss

if [ -z "${CUSTOM_PROMPT_RDBMS_TYPE}" ];
then
  echo "Custom Prompt Engine RDBMS Type is not defined"
else
  echo "Custom Prompt Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss RDBMS_TYPE "$CUSTOM_PROMPT_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_PROMPT_DRIVER}" ];
then
  echo "Custom Prompt Driver is not defined"
else
  echo "Custom Prompt Driver is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss DRIVER "$CUSTOM_PROMPT_DRIVER"
fi

if [ -z "${CUSTOM_PROMPT_DATABASE}" ];
then
  echo "Custom Prompt Database is not defined"
else
  echo "Custom Prompt Database is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss DATABASE "$CUSTOM_PROMPT_DATABASE"
fi

if [ -z "${CUSTOM_PROMPT_SCHEMA}" ];
then
  echo "Custom Prompt Schema is not defined"
else
  echo "Custom Prompt Schema is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss SCHEMA "$CUSTOM_PROMPT_SCHEMA"
fi

if [ -z "${CUSTOM_PROMPT_USERNAME}" ];
then
  echo "Custom Prompt USERNAME is not defined"
else
  echo "Custom Prompt USERNAME is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss USERNAME "$CUSTOM_PROMPT_USERNAME"
fi

if [ -z "${CUSTOM_PROMPT_PASSWORD}" ];
then
  echo "Custom Prompt PASSWORD is not defined"
else
  echo "Custom Prompt PASSWORD is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss PASSWORD "$CUSTOM_PROMPT_PASSWORD"
fi

if [ -z "${CUSTOM_PROMPT_CONNECTION_URL}" ];
then
  echo "Custom Prompt CONNECTION_URL is not defined"
else
  echo "Custom Prompt CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss CONNECTION_URL "$CUSTOM_PROMPT_CONNECTION_URL"
fi

if [ -z "${CUSTOM_PROMPT_USE_CONNECTION_POOLING}" ];
then
  echo "Custom Prompt USE_CONNECTION_POOLING is not defined"
else
  echo "Custom Prompt USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss USE_CONNECTION_POOLING "$CUSTOM_PROMPT_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_PROMPT_POOL_MIN_SIZE}" ];
then
  echo "Custom Prompt POOL_MIN_SIZE is not defined"
else
  echo "Custom Prompt POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss POOL_MIN_SIZE "$CUSTOM_PROMPT_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_PROMPT_POOL_MAX_SIZE}" ];
then
  echo "Custom Prompt POOL_MAX_SIZE is not defined"
else
  echo "Custom Prompt POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss POOL_MAX_SIZE "$CUSTOM_PROMPT_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_PROMPT_AUTO_COMMIT}" ];
then
  echo "Custom Prompt AUTO_COMMIT is not defined"
else
  echo "Custom Prompt AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/PromptDatabase.smss AUTO_COMMIT "$CUSTOM_PROMPT_AUTO_COMMIT"
fi
