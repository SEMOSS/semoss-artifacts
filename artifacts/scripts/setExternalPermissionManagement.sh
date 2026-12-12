. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_ENABLED}" ];
then echo "No defined external permissino management enabled"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_ENABLED "$EXTERNAL_PERMISSION_MANAGEMENT_ENABLED"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_URL}" ];
then echo "No defined external permission management url"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_URL "$EXTERNAL_PERMISSION_MANAGEMENT_URL"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_AUTH_USERNAME}" ];
then echo "No defined external permission management auth username"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_AUTH_USERNAME "$EXTERNAL_PERMISSION_MANAGEMENT_AUTH_USERNAME"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_AUTH_PASSWORD}" ];
then echo "No defined external permission management auth password"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_AUTH_PASSWORD "$EXTERNAL_PERMISSION_MANAGEMENT_AUTH_PASSWORD"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_REQUEST_KEY}" ];
then echo "No defined external permission management request key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_REQUEST_KEY "$EXTERNAL_PERMISSION_MANAGEMENT_REQUEST_KEY"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_RESPONSE_JMES_PATH}" ];
then echo "No defined external permission response jmes path"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_RESPONSE_JMES_PATH "$EXTERNAL_PERMISSION_MANAGEMENT_RESPONSE_JMES_PATH"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_ENGINEID}" ];
then echo "No defined external permission management engineid key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_ENGINEID "$EXTERNAL_PERMISSION_MANAGEMENT_ENGINEID"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_ENGINENAME}" ];
then echo "No defined external permission management enginename key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_ENGINENAME "$EXTERNAL_PERMISSION_MANAGEMENT_ENGINENAME"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_ENGINETYPE}" ];
then echo "No defined external permission management enginetype key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_ENGINETYPE "$EXTERNAL_PERMISSION_MANAGEMENT_ENGINETYPE"
fi

if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_ENGINESUBTYPE}" ];
then echo "No defined external permission management enginesubtype key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_ENGINESUBTYPE "$EXTERNAL_PERMISSION_MANAGEMENT_ENGINESUBTYPE"
fi


if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_DEFAULT_ENGINE_TYPE}" ];
then echo "No defined external permission management default engine type"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_DEFAULT_ENGINE_TYPE "$EXTERNAL_PERMISSION_MANAGEMENT_DEFAULT_ENGINE_TYPE"
fi


if [ -z "${EXTERNAL_PERMISSION_MANAGEMENT_DEFAULT_PERMISSION}" ];
then echo "No defined external permission management default permission"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_PERMISSION_MANAGEMENT_DEFAULT_PERMISSION "$EXTERNAL_PERMISSION_MANAGEMENT_DEFAULT_PERMISSION"
fi



if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_ENABLED}" ];
then echo "No defined external database management enabled"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_ENABLED "$EXTERNAL_DATABASE_MANAGEMENT_ENABLED"
fi

if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_URL}" ];
then echo "No defined external database management url"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_URL "$EXTERNAL_DATABASE_MANAGEMENT_URL"
fi

if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_AUTH_USERNAME}" ];
then echo "No defined external database management auth username"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_AUTH_USERNAME "$EXTERNAL_DATABASE_MANAGEMENT_AUTH_USERNAME"
fi

if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_AUTH_PASSWORD}" ];
then echo "No defined external database management auth password"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_AUTH_PASSWORD "$EXTERNAL_DATABASE_MANAGEMENT_AUTH_PASSWORD"
fi

if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_REQUEST_KEY}" ];
then echo "No defined external database management request key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_REQUEST_KEY "$EXTERNAL_DATABASE_MANAGEMENT_REQUEST_KEY"
fi

if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_RESPONSE_JMES_PATH}" ];
then echo "No defined external database management response jmes path"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_RESPONSE_JMES_PATH "$EXTERNAL_DATABASE_MANAGEMENT_RESPONSE_JMES_PATH"
fi

if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_TABLENAME}" ];
then echo "No defined external database management tablename key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_TABLENAME "$EXTERNAL_DATABASE_MANAGEMENT_TABLENAME"
fi

if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_COLUMNNAME}" ];
then echo "No defined external database management columnname key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_COLUMNNAME "$EXTERNAL_DATABASE_MANAGEMENT_COLUMNNAME"
fi

if [ -z "${EXTERNAL_DATABASE_MANAGEMENT_DATATYPE}" ];
then echo "No defined external database management datatype key"
else
put_prop /opt/semosshome/RDF_Map.prop EXTERNAL_DATABASE_MANAGEMENT_DATATYPE "$EXTERNAL_DATABASE_MANAGEMENT_DATATYPE"
fi
 