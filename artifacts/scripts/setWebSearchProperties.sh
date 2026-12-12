#!/bin/bash
# web search in RDF_Map.prop; only turn it on where a SearXNG service runs (SEARXNG_URL points at it)
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

RDF=/opt/semosshome/RDF_Map.prop

if [ -n "${WEB_SEARCH_ENABLED}" ];
then
  echo "Setting WEB_SEARCH_ENABLED"
  put_prop "$RDF" WEB_SEARCH_ENABLED "$WEB_SEARCH_ENABLED"
fi
