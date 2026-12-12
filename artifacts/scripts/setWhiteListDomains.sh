. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -n "$WHITE_LIST_DOMAINS" ]
then put_prop /opt/semosshome/RDF_Map.prop WHITE_LIST_DOMAINS "$WHITE_LIST_DOMAINS"
fi
