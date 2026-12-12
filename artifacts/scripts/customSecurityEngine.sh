. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/security.smss

if [ -z "${CUSTOM_SECURITY_RDBMS_TYPE}" ];
then
  echo "Custom Security Engine RDBMS Type is not defined"
else
  echo "Custom Security Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/security.smss RDBMS_TYPE "$CUSTOM_SECURITY_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_SECURITY_DRIVER}" ];
then
  echo "Custom Security Driver is not defined"
else
  echo "Custom Security Driver is defined"
  put_prop /opt/semosshome/db/security.smss DRIVER "$CUSTOM_SECURITY_DRIVER"
fi

if [ -z "${CUSTOM_SECURITY_DATABASE}" ];
then
  echo "Custom Security Database is not defined"
else
  echo "Custom Security Database is defined"
  put_prop /opt/semosshome/db/security.smss DATABASE "$CUSTOM_SECURITY_DATABASE"
fi

if [ -z "${CUSTOM_SECURITY_SCHEMA}" ];
then
  echo "Custom Security Schema is not defined"
else
  echo "Custom Security Schema is defined"
  put_prop /opt/semosshome/db/security.smss SCHEMA "$CUSTOM_SECURITY_SCHEMA"
fi

if [ -z "${CUSTOM_SECURITY_USERNAME}" ];
then
  echo "Custom Security USERNAME is not defined"
else
  echo "Custom Security USERNAME is defined"
  put_prop /opt/semosshome/db/security.smss USERNAME "$CUSTOM_SECURITY_USERNAME"
fi

if [ -z "${CUSTOM_SECURITY_PASSWORD}" ];
then
  echo "Custom Security PASSWORD is not defined"
else
  echo "Custom Security PASSWORD is defined"
  put_prop /opt/semosshome/db/security.smss PASSWORD "$CUSTOM_SECURITY_PASSWORD"
fi

if [ -z "${CUSTOM_SECURITY_CONNECTION_URL}" ];
then
  echo "Custom Security CONNECTION_URL is not defined"
else
  echo "Custom Security CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/security.smss CONNECTION_URL "$CUSTOM_SECURITY_CONNECTION_URL"
fi

if [ -z "${CUSTOM_SECURITY_USE_CONNECTION_POOLING}" ];
then
  echo "Custom Security USE_CONNECTION_POOLING is not defined"
else
  echo "Custom Security USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/security.smss USE_CONNECTION_POOLING "$CUSTOM_SECURITY_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_SECURITY_POOL_MIN_SIZE}" ];
then
  echo "Custom Security POOL_MIN_SIZE is not defined"
else
  echo "Custom Security POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/security.smss POOL_MIN_SIZE "$CUSTOM_SECURITY_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_SECURITY_POOL_MAX_SIZE}" ];
then
  echo "Custom Security POOL_MAX_SIZE is not defined"
else
  echo "Custom Security POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/security.smss POOL_MAX_SIZE "$CUSTOM_SECURITY_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_SECURITY_AUTO_COMMIT}" ];
then
  echo "Custom Security AUTO_COMMIT is not defined"
else
  echo "Custom Security AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/security.smss AUTO_COMMIT "$CUSTOM_SECURITY_AUTO_COMMIT"
fi
