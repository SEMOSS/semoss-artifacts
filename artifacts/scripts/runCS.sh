#!/bin/bash
# Container entrypoint: applies the configuration in runConfiguration.sh, then starts Tomcat in the foreground.

# sourced, so the SCRIPT_TOMCAT_HOME it finds is set here too
. /opt/semoss-artifacts/artifacts/scripts/runConfiguration.sh

# in the background, so a slow or failed download never holds up the start
bash /opt/semoss-artifacts/artifacts/scripts/downloadLocationDatabase.sh &

cd $SCRIPT_TOMCAT_HOME/bin
./start.sh
