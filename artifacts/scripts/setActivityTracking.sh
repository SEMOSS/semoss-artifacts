. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "$USER_TRACKING_ENABLED" ]; then
echo "No user tracking enabled flag"
else put_prop /opt/semosshome/RDF_Map.prop USER_TRACKING_ENABLED "$USER_TRACKING_ENABLED"
fi

if [ -z "$USER_TRACKING_METHOD" ]; then 
echo "No user tracking method"
else put_prop /opt/semosshome/RDF_Map.prop USER_TRACKING_METHOD "$USER_TRACKING_METHOD"
fi
