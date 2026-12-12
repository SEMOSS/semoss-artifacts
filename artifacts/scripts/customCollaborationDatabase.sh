. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/Collaboration.smss

if [ -z "${CUSTOM_COLLABORATION_RDBMS_TYPE}" ];
then
  echo "Custom Collaboration Engine RDBMS Type is not defined"
else
  echo "Custom Collaboration Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/Collaboration.smss RDBMS_TYPE "$CUSTOM_COLLABORATION_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_COLLABORATION_DRIVER}" ];
then
  echo "Custom Collaboration Driver is not defined"
else
  echo "Custom Collaboration Driver is defined"
  put_prop /opt/semosshome/db/Collaboration.smss DRIVER "$CUSTOM_COLLABORATION_DRIVER"
fi

if [ -z "${CUSTOM_COLLABORATION_DATABASE}" ];
then
  echo "Custom Collaboration Database is not defined"
else
  echo "Custom Collaboration Database is defined"
  put_prop /opt/semosshome/db/Collaboration.smss DATABASE "$CUSTOM_COLLABORATION_DATABASE"
fi

if [ -z "${CUSTOM_COLLABORATION_SCHEMA}" ];
then
  echo "Custom Collaboration Schema is not defined"
else
  echo "Custom Collaboration Schema is defined"
  put_prop /opt/semosshome/db/Collaboration.smss SCHEMA "$CUSTOM_COLLABORATION_SCHEMA"
fi

if [ -z "${CUSTOM_COLLABORATION_USERNAME}" ];
then
  echo "Custom Collaboration USERNAME is not defined"
else
  echo "Custom Collaboration USERNAME is defined"
  put_prop /opt/semosshome/db/Collaboration.smss USERNAME "$CUSTOM_COLLABORATION_USERNAME"
fi

if [ -z "${CUSTOM_COLLABORATION_PASSWORD}" ];
then
  echo "Custom Collaboration PASSWORD is not defined"
else
  echo "Custom Collaboration PASSWORD is defined"
  put_prop /opt/semosshome/db/Collaboration.smss PASSWORD "$CUSTOM_COLLABORATION_PASSWORD"
fi

if [ -z "${CUSTOM_COLLABORATION_CONNECTION_URL}" ];
then
  echo "Custom Collaboration CONNECTION_URL is not defined"
else
  echo "Custom Collaboration CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/Collaboration.smss CONNECTION_URL "$CUSTOM_COLLABORATION_CONNECTION_URL"
fi

if [ -z "${CUSTOM_COLLABORATION_USE_CONNECTION_POOLING}" ];
then
  echo "Custom Collaboration USE_CONNECTION_POOLING is not defined"
else
  echo "Custom Collaboration USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/Collaboration.smss USE_CONNECTION_POOLING "$CUSTOM_COLLABORATION_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_COLLABORATION_POOL_MIN_SIZE}" ];
then
  echo "Custom Collaboration POOL_MIN_SIZE is not defined"
else
  echo "Custom Collaboration POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/Collaboration.smss POOL_MIN_SIZE "$CUSTOM_COLLABORATION_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_COLLABORATION_POOL_MAX_SIZE}" ];
then
  echo "Custom Collaboration POOL_MAX_SIZE is not defined"
else
  echo "Custom Collaboration POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/Collaboration.smss POOL_MAX_SIZE "$CUSTOM_COLLABORATION_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_COLLABORATION_USE_AUTO_COMMIT}" ];
then
  echo "Custom Collaboration AUTO_COMMIT is not defined"
else
  echo "Custom Collaboration AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/Collaboration.smss AUTO_COMMIT "$CUSTOM_COLLABORATION_USE_AUTO_COMMIT"
fi