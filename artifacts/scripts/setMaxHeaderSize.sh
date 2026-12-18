#!/bin/bash
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

SEMOSS_MAX_HEADER_SIZE="$1"
SCRIPT_TOMCAT_HOME="$2"

if grep -q 'maxHttpHeaderSize="' "$SCRIPT_TOMCAT_HOME/conf/server.xml"; then
    sed -i "s/maxHttpHeaderSize=\"[^\"]*\"/maxHttpHeaderSize=\"$(xml_value "$SEMOSS_MAX_HEADER_SIZE")\"/" "$SCRIPT_TOMCAT_HOME/conf/server.xml"
else
    sed -i "s/port=\"8080\"/port=\"8080\" maxHttpHeaderSize=\"$(xml_value "$SEMOSS_MAX_HEADER_SIZE")\"/" "$SCRIPT_TOMCAT_HOME/conf/server.xml"
fi
