. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${BLACK_LIST_DOMAINS}" ];
then echo "No defined black list domains"
else
put_prop /opt/semosshome/RDF_Map.prop BLACK_LIST_DOMAINS "$BLACK_LIST_DOMAINS"
fi
