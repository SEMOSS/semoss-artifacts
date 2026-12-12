. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/UserTrackingDatabase.smss

if [ -z "${CUSTOM_USER_TRACKING_RDBMS_TYPE}" ];
then
  echo "Custom user tracking Engine RDBMS Type is not defined"
else
  echo "Custom user tracking Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss RDBMS_TYPE "$CUSTOM_USER_TRACKING_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_USER_TRACKING_DRIVER}" ];
then
  echo "Custom user tracking Driver is not defined"
else
  echo "Custom user tracking Driver is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss DRIVER "$CUSTOM_USER_TRACKING_DRIVER"
fi

if [ -z "${CUSTOM_USER_TRACKING_DATABASE}" ];
then
  echo "Custom user tracking Database is not defined"
else
  echo "Custom user tracking Database is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss DATABASE "$CUSTOM_USER_TRACKING_DATABASE"
fi

if [ -z "${CUSTOM_USER_TRACKING_SCHEMA}" ];
then
  echo "Custom user tracking Schema is not defined"
else
  echo "Custom user tracking Schema is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss SCHEMA "$CUSTOM_USER_TRACKING_SCHEMA"
fi

if [ -z "${CUSTOM_USER_TRACKING_USERNAME}" ];
then
  echo "Custom user tracking USERNAME is not defined"
else
  echo "Custom user tracking USERNAME is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss USERNAME "$CUSTOM_USER_TRACKING_USERNAME"
fi

if [ -z "${CUSTOM_USER_TRACKING_PASSWORD}" ];
then
  echo "Custom user tracking PASSWORD is not defined"
else
  echo "Custom user tracking PASSWORD is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss PASSWORD "$CUSTOM_USER_TRACKING_PASSWORD"
fi

if [ -z "${CUSTOM_USER_TRACKING_CONNECTION_URL}" ];
then
  echo "Custom user tracking CONNECTION_URL is not defined"
else
  echo "Custom user tracking CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss CONNECTION_URL "$CUSTOM_USER_TRACKING_CONNECTION_URL"
fi

if [ -z "${CUSTOM_USER_TRACKING_USE_CONNECTION_POOLING}" ];
then
  echo "Custom user tracking USE_CONNECTION_POOLING is not defined"
else
  echo "Custom user tracking USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss USE_CONNECTION_POOLING "$CUSTOM_USER_TRACKING_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_USER_TRACKING_POOL_MIN_SIZE}" ];
then
  echo "Custom user tracking POOL_MIN_SIZE is not defined"
else
  echo "Custom user tracking POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss POOL_MIN_SIZE "$CUSTOM_USER_TRACKING_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_USER_TRACKING_POOL_MAX_SIZE}" ];
then
  echo "Custom user tracking POOL_MAX_SIZE is not defined"
else
  echo "Custom user tracking POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss POOL_MAX_SIZE "$CUSTOM_USER_TRACKING_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_USER_TRACKING_AUTO_COMMIT}" ];
then
  echo "Custom user tracking AUTO_COMMIT is not defined"
else
  echo "Custom user tracking AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/UserTrackingDatabase.smss AUTO_COMMIT "$CUSTOM_USER_TRACKING_AUTO_COMMIT"
fi
