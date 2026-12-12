#!/bin/bash
# Container entrypoint: applies the configuration in runConfiguration.sh, then starts Tomcat in the foreground.

# sourced, so the SCRIPT_TOMCAT_HOME it finds is set here too
. /opt/semoss-artifacts/artifacts/scripts/runConfiguration.sh

cd $SCRIPT_TOMCAT_HOME/bin
./start.sh
