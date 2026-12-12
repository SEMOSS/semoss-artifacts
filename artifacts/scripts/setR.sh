. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ "$R_ON" = "true" ]
then put_prop /opt/semosshome/RDF_Map.prop USE_R true
fi

if [ "$R_ON" = "false" ]
then put_prop /opt/semosshome/RDF_Map.prop USE_R false
fi

if [ "$R_CONNECTION_TYPE" = "JRI" ]
then put_prop /opt/semosshome/RDF_Map.prop R_CONNECTION_JRI true
fi

if [ "$R_CONNECTION_TYPE" = "Rserve" ]
then put_prop /opt/semosshome/RDF_Map.prop R_CONNECTION_JRI false
put_prop /opt/semosshome/RDF_Map.prop IS_USER_RSERVE false
fi

if [ "$R_CONNECTION_TYPE" = "User_Rserve_Pooled" ]
then put_prop /opt/semosshome/RDF_Map.prop R_CONNECTION_JRI false
put_prop /opt/semosshome/RDF_Map.prop IS_USER_RSERVE true
put_prop /opt/semosshome/RDF_Map.prop R_USER_CONNECTION_TYPE pooled
put_prop /opt/semosshome/RDF_Map.prop RSERVE_CONNECTION_POOL_SIZE "$R_POOL_SIZE"
fi

if [ "$R_CONNECTION_TYPE" = "User_Rserve_Dedicated" ]
then put_prop /opt/semosshome/RDF_Map.prop R_CONNECTION_JRI false
put_prop /opt/semosshome/RDF_Map.prop IS_USER_RSERVE true
put_prop /opt/semosshome/RDF_Map.prop R_USER_CONNECTION_TYPE dedicated
fi

if [ "$R_CONNECTION_TYPE" = "User_Rserve_Single" ]
then put_prop /opt/semosshome/RDF_Map.prop R_CONNECTION_JRI false
put_prop /opt/semosshome/RDF_Map.prop IS_USER_RSERVE true
put_prop /opt/semosshome/RDF_Map.prop R_USER_CONNECTION_TYPE single
fi

if [ "$R_USER_RECOVERY" = "true" ]
then put_prop /opt/semosshome/RDF_Map.prop R_USER_RECOVERY_DEFAULT true
fi

if [ "$R_USER_RECOVERY" = "false" ]
then put_prop /opt/semosshome/RDF_Map.prop R_USER_RECOVERY_DEFAULT false
fi

if [ "$DEFAULT_SCRIPTING_LANGUAGE" = "R" ]
then put_prop /opt/semosshome/RDF_Map.prop DEFAULT_SCRIPTING_LANGUAGE R
fi

