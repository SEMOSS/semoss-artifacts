. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/themes.smss

if [ -z "${CUSTOM_THEMES_RDBMS_TYPE}" ];
then
  echo "Custom themes Engine RDBMS Type is not defined"
else
  echo "Custom themes Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/themes.smss RDBMS_TYPE "$CUSTOM_THEMES_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_THEMES_DRIVER}" ];
then
  echo "Custom themes Driver is not defined"
else
  echo "Custom themes Driver is defined"
  put_prop /opt/semosshome/db/themes.smss DRIVER "$CUSTOM_THEMES_DRIVER"
fi

if [ -z "${CUSTOM_THEMES_DATABASE}" ];
then
  echo "Custom themes Database is not defined"
else
  echo "Custom themes Database is defined"
  put_prop /opt/semosshome/db/themes.smss DATABASE "$CUSTOM_THEMES_DATABASE"
fi

if [ -z "${CUSTOM_THEMES_SCHEMA}" ];
then
  echo "Custom themes Schema is not defined"
else
  echo "Custom themes Schema is defined"
  put_prop /opt/semosshome/db/themes.smss SCHEMA "$CUSTOM_THEMES_SCHEMA"
fi

if [ -z "${CUSTOM_THEMES_USERNAME}" ];
then
  echo "Custom themes USERNAME is not defined"
else
  echo "Custom themes USERNAME is defined"
  put_prop /opt/semosshome/db/themes.smss USERNAME "$CUSTOM_THEMES_USERNAME"
fi

if [ -z "${CUSTOM_THEMES_PASSWORD}" ];
then
  echo "Custom themes PASSWORD is not defined"
else
  echo "Custom themes PASSWORD is defined"
  put_prop /opt/semosshome/db/themes.smss PASSWORD "$CUSTOM_THEMES_PASSWORD"
fi

if [ -z "${CUSTOM_THEMES_CONNECTION_URL}" ];
then
  echo "Custom themes CONNECTION_URL is not defined"
else
  echo "Custom themes CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/themes.smss CONNECTION_URL "$CUSTOM_THEMES_CONNECTION_URL"
fi

if [ -z "${CUSTOM_THEMES_USE_CONNECTION_POOLING}" ];
then
  echo "Custom themes USE_CONNECTION_POOLING is not defined"
else
  echo "Custom themes USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/themes.smss USE_CONNECTION_POOLING "$CUSTOM_THEMES_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_THEMES_POOL_MIN_SIZE}" ];
then
  echo "Custom themes POOL_MIN_SIZE is not defined"
else
  echo "Custom themes POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/themes.smss POOL_MIN_SIZE "$CUSTOM_THEMES_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_THEMES_POOL_MAX_SIZE}" ];
then
  echo "Custom themes POOL_MAX_SIZE is not defined"
else
  echo "Custom themes POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/themes.smss POOL_MAX_SIZE "$CUSTOM_THEMES_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_THEMES_AUTO_COMMIT}" ];
then
  echo "Custom themes AUTO_COMMIT is not defined"
else
  echo "Custom themes AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/themes.smss AUTO_COMMIT "$CUSTOM_THEMES_AUTO_COMMIT"
fi
