. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/LocalMasterDatabase.smss

if [ -z "${CUSTOM_LM_RDBMS_TYPE}" ];
then
  echo "Custom Localmaster Engine RDBMS Type is not defined"
else
  echo "Custom Localmaster Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss RDBMS_TYPE "$CUSTOM_LM_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_LM_DRIVER}" ];
then
  echo "Custom Localmaster Driver is not defined"
else
  echo "Custom Localmaster Driver is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss DRIVER "$CUSTOM_LM_DRIVER"
fi

if [ -z "${CUSTOM_LM_DATABASE}" ];
then
  echo "Custom Localmaster Database is not defined"
else
  echo "Custom Localmaster Database is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss DATABASE "$CUSTOM_LM_DATABASE"
fi

if [ -z "${CUSTOM_LM_SCHEMA}" ];
then
  echo "Custom Localmaster Schema is not defined"
else
  echo "Custom Localmaster Schema is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss SCHEMA "$CUSTOM_LM_SCHEMA"
fi

if [ -z "${CUSTOM_LM_USERNAME}" ];
then
  echo "Custom Localmaster USERNAME is not defined"
else
  echo "Custom Localmaster USERNAME is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss USERNAME "$CUSTOM_LM_USERNAME"
fi

if [ -z "${CUSTOM_LM_PASSWORD}" ];
then
  echo "Custom Localmaster PASSWORD is not defined"
else
  echo "Custom Localmaster PASSWORD is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss PASSWORD "$CUSTOM_LM_PASSWORD"
fi

if [ -z "${CUSTOM_LM_CONNECTION_URL}" ];
then
  echo "Custom Localmaster CONNECTION_URL is not defined"
else
  echo "Custom Localmaster CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss CONNECTION_URL "$CUSTOM_LM_CONNECTION_URL"
fi

if [ -z "${CUSTOM_LM_USE_CONNECTION_POOLING}" ];
then
  echo "Custom Localmaster USE_CONNECTION_POOLING is not defined"
else
  echo "Custom Localmaster USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss USE_CONNECTION_POOLING "$CUSTOM_LM_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_LM_POOL_MIN_SIZE}" ];
then
  echo "Custom Localmaster POOL_MIN_SIZE is not defined"
else
  echo "Custom Localmaster POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss POOL_MIN_SIZE "$CUSTOM_LM_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_LM_POOL_MAX_SIZE}" ];
then
  echo "Custom Localmaster POOL_MAX_SIZE is not defined"
else
  echo "Custom Localmaster POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss POOL_MAX_SIZE "$CUSTOM_LM_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_LM_AUTO_COMMIT}" ];
then
  echo "Custom Localmaster AUTO_COMMIT is not defined"
else
  echo "Custom Localmaster AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/LocalMasterDatabase.smss AUTO_COMMIT "$CUSTOM_LM_AUTO_COMMIT"
fi
