. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${DISABLE_TERMINAL}" ];
then echo "No disable terminal -updated default value used"
else
put_prop /opt/semosshome/RDF_Map.prop DISABLE_TERMINAL "$DISABLE_TERMINAL"
fi

if [ -z "${DISABLE_R_TERMINAL}" ];
then echo "No disable R terminal -updated default value used"
else
put_prop /opt/semosshome/RDF_Map.prop DISABLE_R_TERMINAL "$DISABLE_R_TERMINAL"
fi


if [ -z "${DISABLE_PY_TERMINAL}" ];
then echo "No disable Py terminal -updated default value used"
else
put_prop /opt/semosshome/RDF_Map.prop DISABLE_PY_TERMINAL "$DISABLE_PY_TERMINAL"
fi


if [ -z "${DISABLE_GIT_TERMINAL}" ];
then echo "No disable git terminal -updated default value used"
else
put_prop /opt/semosshome/RDF_Map.prop DISABLE_GIT_TERMINAL "$DISABLE_GIT_TERMINAL"
fi
