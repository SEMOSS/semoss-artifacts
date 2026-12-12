. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "$DEFAULT_INSIGHT_CACHEABLE" ]; then
echo "No default insight cacheable"
else put_prop /opt/semosshome/RDF_Map.prop DEFAULT_INSIGHT_CACHEABLE "$DEFAULT_INSIGHT_CACHEABLE"
fi

if [ -z "$DEFAULT_INSIGHT_CACHE_MINUTES" ]; then 
echo "No default insight cache minutes"
else put_prop /opt/semosshome/RDF_Map.prop DEFAULT_INSIGHT_CACHE_MINUTES "$DEFAULT_INSIGHT_CACHE_MINUTES"
fi

if [ -z "$DEFAULT_INSIGHT_CACHE_CRON" ]; then 
echo "No default insight cache cron"
else put_prop /opt/semosshome/RDF_Map.prop DEFAULT_INSIGHT_CACHE_CRON "$DEFAULT_INSIGHT_CACHE_CRON"
fi

if [ -z "$DEFAULT_INSIGHT_CACHE_ENCRYPT" ]; then
echo "No default insight cache encrypt"
else put_prop /opt/semosshome/RDF_Map.prop DEFAULT_INSIGHT_CACHE_ENCRYPT "$DEFAULT_INSIGHT_CACHE_ENCRYPT"
fi
