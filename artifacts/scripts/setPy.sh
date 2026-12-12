. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ "$PY_ON" = "true" ]
then put_prop /opt/semosshome/RDF_Map.prop USE_PYTHON true
fi

if [ "$PY_ON" = "false" ]
then put_prop /opt/semosshome/RDF_Map.prop USE_PYTHON false
fi

if [ -z "${PY_SERVER_USER}" ];
then echo "No defined user for running native py server"
else
put_prop /opt/semosshome/RDF_Map.prop PY_SERVER_USER "$PY_SERVER_USER"
fi

if [ -z "${PYTHONHOME_SITE_PACKAGES}" ];
then echo "No specific python home site packages declared"
else
put_prop /opt/semosshome/RDF_Map.prop PYTHONHOME_SITE_PACKAGES "$PYTHONHOME_SITE_PACKAGES"
fi

if [ -z "${SMSS_PYTHONHOME}" ];
then echo "No specific pythonhome for rdf map declared"
else
put_prop /opt/semosshome/RDF_Map.prop PYTHONHOME "$SMSS_PYTHONHOME"
fi

if [ "$DEFAULT_SCRIPTING_LANGUAGE" = "PY" ]
then put_prop /opt/semosshome/RDF_Map.prop DEFAULT_SCRIPTING_LANGUAGE PY
fi
