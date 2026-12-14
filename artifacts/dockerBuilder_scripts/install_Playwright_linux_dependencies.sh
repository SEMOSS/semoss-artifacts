#!/bin/bash
set -e

# Playwright runs a bundled Node.js driver that links libatomic.so.1. It is needed
# here to run install-deps, and whenever SEMOSS starts Playwright in the image.
apt-get update -qq
apt-get install -y -qq libatomic1

# Install Playwright dependencies and the chromium browser binaries
if [ -f "/tmp/pom.xml" ]; then 
  mvn exec:java -e -D exec.mainClass=com.microsoft.playwright.CLI -D exec.args="install-deps chromium"
else
  echo "pom file not found"
fi