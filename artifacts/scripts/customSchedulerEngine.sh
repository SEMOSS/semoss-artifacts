. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/scheduler.smss

if [ -z "${CUSTOM_SCHEDULER_RDBMS_TYPE}" ];
then
  echo "Custom scheduler Engine RDBMS Type is not defined"
else
  echo "Custom scheduler Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/scheduler.smss RDBMS_TYPE "$CUSTOM_SCHEDULER_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_SCHEDULER_DRIVER}" ];
then
  echo "Custom scheduler Driver is not defined"
else
  echo "Custom scheduler Driver is defined"
  put_prop /opt/semosshome/db/scheduler.smss DRIVER "$CUSTOM_SCHEDULER_DRIVER"
fi

if [ -z "${CUSTOM_SCHEDULER_DATABASE}" ];
then
  echo "Custom scheduler Database is not defined"
else
  echo "Custom scheduler Database is defined"
  put_prop /opt/semosshome/db/scheduler.smss DATABASE "$CUSTOM_SCHEDULER_DATABASE"
fi

if [ -z "${CUSTOM_SCHEDULER_SCHEMA}" ];
then
  echo "Custom scheduler Schema is not defined"
else
  echo "Custom scheduler Schema is defined"
  put_prop /opt/semosshome/db/scheduler.smss SCHEMA "$CUSTOM_SCHEDULER_SCHEMA"
fi

if [ -z "${CUSTOM_SCHEDULER_USERNAME}" ];
then
  echo "Custom scheduler USERNAME is not defined"
else
  echo "Custom scheduler USERNAME is defined"
  put_prop /opt/semosshome/db/scheduler.smss USERNAME "$CUSTOM_SCHEDULER_USERNAME"
fi

if [ -z "${CUSTOM_SCHEDULER_PASSWORD}" ];
then
  echo "Custom scheduler PASSWORD is not defined"
else
  echo "Custom scheduler PASSWORD is defined"
  put_prop /opt/semosshome/db/scheduler.smss PASSWORD "$CUSTOM_SCHEDULER_PASSWORD"
fi

if [ -z "${CUSTOM_SCHEDULER_CONNECTION_URL}" ];
then
  echo "Custom scheduler CONNECTION_URL is not defined"
else
  echo "Custom scheduler CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/scheduler.smss CONNECTION_URL "$CUSTOM_SCHEDULER_CONNECTION_URL"
fi

if [ -z "${CUSTOM_SCHEDULER_USE_CONNECTION_POOLING}" ];
then
  echo "Custom scheduler USE_CONNECTION_POOLING is not defined"
else
  echo "Custom scheduler USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/scheduler.smss USE_CONNECTION_POOLING "$CUSTOM_SCHEDULER_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_SCHEDULER_POOL_MIN_SIZE}" ];
then
  echo "Custom scheduler POOL_MIN_SIZE is not defined"
else
  echo "Custom scheduler POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/scheduler.smss POOL_MIN_SIZE "$CUSTOM_SCHEDULER_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_SCHEDULER_POOL_MAX_SIZE}" ];
then
  echo "Custom scheduler POOL_MAX_SIZE is not defined"
else
  echo "Custom scheduler POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/scheduler.smss POOL_MAX_SIZE "$CUSTOM_SCHEDULER_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_SCHEDULER_AUTO_COMMIT}" ];
then
  echo "Custom scheduler AUTO_COMMIT is not defined"
else
  echo "Custom scheduler AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/scheduler.smss AUTO_COMMIT "$CUSTOM_SCHEDULER_AUTO_COMMIT"
fi
