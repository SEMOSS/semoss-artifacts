. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/AuditLogs.smss

if [ -z "${CUSTOM_AUDITLOGS_RDBMS_TYPE}" ];
then
  echo "Custom Audit Logs Engine RDBMS Type is not defined"
else
  echo "Custom Audit Logs Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss RDBMS_TYPE "$CUSTOM_AUDITLOGS_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_AUDITLOGS_DRIVER}" ];
then
  echo "Custom Audit Logs Driver is not defined"
else
  echo "Custom Audit Logs Driver is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss DRIVER "$CUSTOM_AUDITLOGS_DRIVER"
fi

if [ -z "${CUSTOM_AUDITLOGS_DATABASE}" ];
then
  echo "Custom Audit Logs Database is not defined"
else
  echo "Custom Audit Logs Database is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss DATABASE "$CUSTOM_AUDITLOGS_DATABASE"
fi

if [ -z "${CUSTOM_AUDITLOGS_SCHEMA}" ];
then
  echo "Custom Audit Logs Schema is not defined"
else
  echo "Custom Audit Logs Schema is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss SCHEMA "$CUSTOM_AUDITLOGS_SCHEMA"
fi

if [ -z "${CUSTOM_AUDITLOGS_USERNAME}" ];
then
  echo "Custom Audit Logs USERNAME is not defined"
else
  echo "Custom Audit Logs USERNAME is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss USERNAME "$CUSTOM_AUDITLOGS_USERNAME"
fi

if [ -z "${CUSTOM_AUDITLOGS_PASSWORD}" ];
then
  echo "Custom Audit Logs PASSWORD is not defined"
else
  echo "Custom Audit Logs PASSWORD is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss PASSWORD "$CUSTOM_AUDITLOGS_PASSWORD"
fi

if [ -z "${CUSTOM_AUDITLOGS_CONNECTION_URL}" ];
then
  echo "Custom Audit Logs CONNECTION_URL is not defined"
else
  echo "Custom Audit Logs CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss CONNECTION_URL "$CUSTOM_AUDITLOGS_CONNECTION_URL"
fi

if [ -z "${CUSTOM_AUDITLOGS_USE_CONNECTION_POOLING}" ];
then
  echo "Custom Audit Logs USE_CONNECTION_POOLING is not defined"
else
  echo "Custom Audit Logs USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss USE_CONNECTION_POOLING "$CUSTOM_AUDITLOGS_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_AUDITLOGS_POOL_MIN_SIZE}" ];
then
  echo "Custom Audit Logs POOL_MIN_SIZE is not defined"
else
  echo "Custom Audit Logs POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss POOL_MIN_SIZE "$CUSTOM_AUDITLOGS_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_AUDITLOGS_POOL_MAX_SIZE}" ];
then
  echo "Custom Audit Logs POOL_MAX_SIZE is not defined"
else
  echo "Custom Audit Logs POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss POOL_MAX_SIZE "$CUSTOM_AUDITLOGS_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_AUDITLOGS_USE_AUTO_COMMIT}" ];
then
  echo "Custom Audit Logs AUTO_COMMIT is not defined"
else
  echo "Custom Audit Logs AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/AuditLogs.smss AUTO_COMMIT "$CUSTOM_AUDITLOGS_USE_AUTO_COMMIT"
fi