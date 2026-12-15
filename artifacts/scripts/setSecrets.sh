. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${SECRET_STORE_ENABLED}" ];
then echo "No defined secret store enabled"
else
put_prop /opt/semosshome/RDF_Map.prop SECRET_STORE_ENABLED "$SECRET_STORE_ENABLED"
fi

if [ -z "${SECRET_STORE_TYPE}" ];
then echo "No defined secret store type"
else
put_prop /opt/semosshome/RDF_Map.prop SECRET_STORE_TYPE "$SECRET_STORE_TYPE"
fi

if [ -z "${SECRETS_DB_PATH}" ];
then echo "No defined secret db path"
else
put_prop /opt/semosshome/RDF_Map.prop SECRETS_DB_PATH "$SECRETS_DB_PATH"
fi

if [ -z "${SECRETS_STORAGE_PATH}" ];
then echo "No defined secret storage path"
else
put_prop /opt/semosshome/RDF_Map.prop SECRETS_STORAGE_PATH "$SECRETS_STORAGE_PATH"
fi

if [ -z "${SECRETS_MODEL_PATH}" ];
then echo "No defined secret model path"
else
put_prop /opt/semosshome/RDF_Map.prop SECRETS_MODEL_PATH "$SECRETS_MODEL_PATH"
fi

if [ -z "${SECRETS_VECTOR_PATH}" ];
then echo "No defined secret vector path"
else
put_prop /opt/semosshome/RDF_Map.prop SECRETS_VECTOR_PATH "$SECRETS_VECTOR_PATH"
fi

if [ -z "${SECRETS_FUNCTION_PATH}" ];
then echo "No defined secret function path"
else
put_prop /opt/semosshome/RDF_Map.prop SECRETS_FUNCTION_PATH "$SECRETS_FUNCTION_PATH"
fi

if [ -z "${SECRETS_PROJECT_PATH}" ];
then echo "No defined secret project path"
else
put_prop /opt/semosshome/RDF_Map.prop SECRETS_PROJECT_PATH "$SECRETS_PROJECT_PATH"
fi

if [ -z "${SECRETS_VENV_PATH}" ];
then echo "No defined secret venv path"
else
put_prop /opt/semosshome/RDF_Map.prop SECRETS_VENV_PATH "$SECRETS_VENV_PATH"
fi


if [ -z "${VAULT_ADDR}" ];
then echo "No defined vault addr"
else
put_prop /opt/semosshome/RDF_Map.prop VAULT_ADDR "$VAULT_ADDR"
fi

if [ -z "${VAULT_TOKEN}" ];
then echo "No defined vault token"
else
put_prop /opt/semosshome/RDF_Map.prop VAULT_TOKEN "$VAULT_TOKEN"
fi


if [ -z "${AZURE_AUTHENTICATE_MODE}" ];
then echo "No defined azure authenticate mode"
else
put_prop /opt/semosshome/RDF_Map.prop AZURE_AUTHENTICATE_MODE "$AZURE_AUTHENTICATE_MODE"
fi

if [ -z "${AZURE_KEYVAULT_NAME}" ];
then echo "No defined azure keyvault name"
else
put_prop /opt/semosshome/RDF_Map.prop AZURE_KEYVAULT_NAME "$AZURE_KEYVAULT_NAME"
fi

if [ -z "${AZURE_CLIENT_ID}" ];
then echo "No defined azure client id"
else
put_prop /opt/semosshome/RDF_Map.prop AZURE_CLIENT_ID "$AZURE_CLIENT_ID"
fi

if [ -z "${AZURE_CLIENT_SECRET}" ];
then echo "No defined azure client secret"
else
put_prop /opt/semosshome/RDF_Map.prop AZURE_CLIENT_SECRET "$AZURE_CLIENT_SECRET"
fi

if [ -z "${AZURE_TENANT_ID}" ];
then echo "No defined azure tenant id"
else
put_prop /opt/semosshome/RDF_Map.prop AZURE_TENANT_ID "$AZURE_TENANT_ID"
fi


if [ -z "${AWS_SECRETS_MANAGER_REGION}" ];
then echo "No defined aws secrets manager region"
else
put_prop /opt/semosshome/RDF_Map.prop AWS_SECRETS_MANAGER_REGION "$AWS_SECRETS_MANAGER_REGION"
fi

if [ -z "${AWS_SECRETS_MANAGER_ENDPOINT}" ];
then echo "No defined aws secrets manager endpoint"
else
put_prop /opt/semosshome/RDF_Map.prop AWS_SECRETS_MANAGER_ENDPOINT "$AWS_SECRETS_MANAGER_ENDPOINT"
fi

if [ -z "${AWS_SECRETS_MANAGER_ACCESS_KEY}" ];
then echo "No defined aws secrets manager access key"
else
put_prop /opt/semosshome/RDF_Map.prop AWS_SECRETS_MANAGER_ACCESS_KEY "$AWS_SECRETS_MANAGER_ACCESS_KEY"
fi

if [ -z "${AWS_SECRETS_MANAGER_SECRET_KEY}" ];
then echo "No defined aws secrets manager secret key"
else
put_prop /opt/semosshome/RDF_Map.prop AWS_SECRETS_MANAGER_SECRET_KEY "$AWS_SECRETS_MANAGER_SECRET_KEY"
fi

if [ -z "${AWS_SECRETS_MANAGER_SESSION_TOKEN}" ];
then echo "No defined aws secrets manager session token"
else
put_prop /opt/semosshome/RDF_Map.prop AWS_SECRETS_MANAGER_SESSION_TOKEN "$AWS_SECRETS_MANAGER_SESSION_TOKEN"
fi

if [ -z "${AWS_SECRETS_MANAGER_KMS_KEY_ID}" ];
then echo "No defined aws secrets manager kms key id"
else
put_prop /opt/semosshome/RDF_Map.prop AWS_SECRETS_MANAGER_KMS_KEY_ID "$AWS_SECRETS_MANAGER_KMS_KEY_ID"
fi

if [ -z "${GCP_SECRET_MANAGER_PROJECT_ID}" ];
then echo "No defined gcp secret manager project id"
else
put_prop /opt/semosshome/RDF_Map.prop GCP_SECRET_MANAGER_PROJECT_ID "$GCP_SECRET_MANAGER_PROJECT_ID"
fi

if [ -z "${GCP_SECRET_MANAGER_CREDENTIALS_FILE}" ];
then echo "No defined gcp secret manager credentials file"
else
put_prop /opt/semosshome/RDF_Map.prop GCP_SECRET_MANAGER_CREDENTIALS_FILE "$GCP_SECRET_MANAGER_CREDENTIALS_FILE"
fi

if [ -z "${GCP_SECRET_MANAGER_ENDPOINT}" ];
then echo "No defined gcp secret manager endpoint"
else
put_prop /opt/semosshome/RDF_Map.prop GCP_SECRET_MANAGER_ENDPOINT "$GCP_SECRET_MANAGER_ENDPOINT"
fi

if [ -z "${GCP_SECRET_MANAGER_REPLICA_LOCATIONS}" ];
then echo "No defined gcp secret manager replica locations"
else
put_prop /opt/semosshome/RDF_Map.prop GCP_SECRET_MANAGER_REPLICA_LOCATIONS "$GCP_SECRET_MANAGER_REPLICA_LOCATIONS"
fi

if [ -z "${SENSITIVE_KEYS}" ];
then echo "No defined sensitive keys"
else
put_prop /opt/semosshome/RDF_Map.prop SENSITIVE_KEYS "$SENSITIVE_KEYS"
fi
