# Quartz scheduler tuning in quartz.properties, the file semosshome ships. Each pair names an env var and
# the property it sets; a property only changes when its env var is set. The data source connection
# (driver, URL, user, password), the driver delegate and clustering are not set here: SEMOSS sets them at
# startup from the scheduler smss and SEMOSS_SCHEDULER_IS_CLUSTER, over whatever this file holds.
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

QUARTZ=/opt/semosshome/quartz.properties

for PAIR in \
    QRTZ_THREADPOOL_CLASS:org.quartz.threadPool.class \
    QRTZ_THREADPOOL_COUNT:org.quartz.threadPool.threadCount \
    QRTZ_JOBSTORE_CLASS:org.quartz.jobStore.class \
    QRTZ_JOBSTORE_PREFIX:org.quartz.jobStore.tablePrefix \
    QRTZ_JOBSTORE_USEPROPERTIES:org.quartz.jobStore.useProperties \
    QRTZ_MYDS_CONNECTIONS:org.quartz.dataSource.myDS.maxConnections \
    QRTZ_MYDS_VALIDATION:org.quartz.dataSource.myDS.validationQuery; do
  ENV_VAR=${PAIR%%:*}
  KEY=${PAIR#*:}
  # the value of the env var that ENV_VAR names
  eval "VALUE=\${$ENV_VAR}"
  if [ -z "$VALUE" ]; then
    continue
  fi

  # the key as a sed pattern, so its dots match only dots
  KEY_PATTERN=$(printf '%s' "$KEY" | sed 's/\./\\./g')
  if ! grep -q "^${KEY_PATTERN}\([[:space:]=:]\|\$\)" "$QUARTZ"; then
    echo "Quartz $KEY not set: $QUARTZ has no $KEY line"
    continue
  fi
  sed -i "s@^${KEY_PATTERN}\([[:space:]=:].*\)\?\$@${KEY}=$(prop_value "$VALUE")@" "$QUARTZ"
  echo "Quartz $KEY set from $ENV_VAR"
done
