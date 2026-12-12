. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

sed -i "s/H2EmbeddedServerEngine/RDBMSNativeEngine/g" /opt/semosshome/db/ModelInferenceLogsDatabase.smss

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_RDBMS_TYPE}" ];
then
  echo "Custom Model Inference Logs Engine RDBMS Type is not defined"
else
  echo "Custom Model Inference Logs Engine RDBMS Type is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss RDBMS_TYPE "$CUSTOM_MODEL_INFERENCE_LOGS_RDBMS_TYPE"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_DRIVER}" ];
then
  echo "Custom Model Inference Logs Driver is not defined"
else
  echo "Custom Model Inference Logs Driver is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss DRIVER "$CUSTOM_MODEL_INFERENCE_LOGS_DRIVER"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_DATABASE}" ];
then
  echo "Custom Model Inference Logs Database is not defined"
else
  echo "Custom Model Inference Logs Database is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss DATABASE "$CUSTOM_MODEL_INFERENCE_LOGS_DATABASE"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_SCHEMA}" ];
then
  echo "Custom Model Inference Logs Schema is not defined"
else
  echo "Custom Model Inference Logs Schema is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss SCHEMA "$CUSTOM_MODEL_INFERENCE_LOGS_SCHEMA"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_USERNAME}" ];
then
  echo "Custom Model Inference Logs USERNAME is not defined"
else
  echo "Custom Model Inference Logs USERNAME is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss USERNAME "$CUSTOM_MODEL_INFERENCE_LOGS_USERNAME"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_PASSWORD}" ];
then
  echo "Custom Model Inference Logs PASSWORD is not defined"
else
  echo "Custom Model Inference Logs PASSWORD is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss PASSWORD "$CUSTOM_MODEL_INFERENCE_LOGS_PASSWORD"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_CONNECTION_URL}" ];
then
  echo "Custom Model Inference Logs CONNECTION_URL is not defined"
else
  echo "Custom Model Inference Logs CONNECTION_URL is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss CONNECTION_URL "$CUSTOM_MODEL_INFERENCE_LOGS_CONNECTION_URL"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_USE_CONNECTION_POOLING}" ];
then
  echo "Custom Model Inference Logs USE_CONNECTION_POOLING is not defined"
else
  echo "Custom Model Inference Logs USE_CONNECTION_POOLING is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss USE_CONNECTION_POOLING "$CUSTOM_MODEL_INFERENCE_LOGS_USE_CONNECTION_POOLING"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_POOL_MIN_SIZE}" ];
then
  echo "Custom Model Inference Logs POOL_MIN_SIZE is not defined"
else
  echo "Custom Model Inference Logs POOL_MIN_SIZE is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss POOL_MIN_SIZE "$CUSTOM_MODEL_INFERENCE_LOGS_POOL_MIN_SIZE"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_POOL_MAX_SIZE}" ];
then
  echo "Custom Model Inference Logs POOL_MAX_SIZE is not defined"
else
  echo "Custom Model Inference Logs POOL_MAX_SIZE is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss POOL_MAX_SIZE "$CUSTOM_MODEL_INFERENCE_LOGS_POOL_MAX_SIZE"
fi

if [ -z "${CUSTOM_MODEL_INFERENCE_LOGS_AUTO_COMMIT}" ];
then
  echo "Custom Model Inference Logs AUTO_COMMIT is not defined"
else
  echo "Custom Model Inference Logs AUTO_COMMIT is defined"
  put_prop /opt/semosshome/db/ModelInferenceLogsDatabase.smss AUTO_COMMIT "$CUSTOM_MODEL_INFERENCE_LOGS_AUTO_COMMIT"
fi
