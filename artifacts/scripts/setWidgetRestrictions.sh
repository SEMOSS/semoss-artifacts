. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "$PIPELINE_LANDING_FILTER" ]; then
echo "No pipline landing filter"
else put_prop /opt/semosshome/RDF_Map.prop PIPELINE_LANDING_FILTER "$PIPELINE_LANDING_FILTER"
fi

if [ -z "$PIPELINE_SOURCE_FILTER" ]; then
echo "No pipeline source filter"
else put_prop /opt/semosshome/RDF_Map.prop PIPELINE_SOURCE_FILTER "$PIPELINE_SOURCE_FILTER"
fi

if [ -z "$WIDGET_TAB_SHARE_EXPORT_LIST" ]; then
echo "No widget tab share/export filtering"
else put_prop /opt/semosshome/RDF_Map.prop WIDGET_TAB_SHARE_EXPORT_LIST "$WIDGET_TAB_SHARE_EXPORT_LIST"
fi
