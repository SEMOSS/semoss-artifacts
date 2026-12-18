#!/bin/bash
. /opt/semoss-artifacts/artifacts/scripts/mavenUnpack.sh

latest_version=`curl -L -s "https://oss.sonatype.org/content/repositories/public/org/semoss/semosscluster/maven-metadata.xml" | grep "<latest>.*</latest>" | sed -e "s#\(.*\)\(<latest>\)\(.*\)\(</latest>\)\(.*\)#\3#g"`
last_updated=`curl -L -s "https://oss.sonatype.org/content/repositories/public/org/semoss/semosscluster/maven-metadata.xml" | grep "<lastUpdated>.*</lastUpdated>" | sed -e "s#\(.*\)\(<lastUpdated>\)\(.*\)\(</lastUpdated>\)\(.*\)#\3#g"`

if [ -f /opt/semoss-artifacts/ver.txt ]; then
        . /opt/semoss-artifacts/ver.txt
else
        version=0.0.1-SNAPSHOT
fi

echo SEMOSS_VERSION environment variable is $SEMOSS_VERSION
echo latest version is $latest_version
echo current version is $version
echo last updated is $last_updated

# If the version is being overridden, or the last updated is greater than the current, then update
if [ -n "${SEMOSS_VERSION}" ] || [ "$last_updated" \> "$updated" ]; then
        # Always use the overridden version if provided 
        if [ -z "${SEMOSS_VERSION}" ]; then
                version=$latest_version
        else
                version="${SEMOSS_VERSION}"
        fi

        # Clear the downloads of an earlier update
        rm -rf /opt/semoss-artifacts/artifacts/cluster/semoss*
        rm -rf /root/.m2/repository/org/semoss

        # Download and package the new version before the installed jar is removed
        echo "Updating to version.. $version"
        maven_unpack /opt/semoss-artifacts/artifacts/cluster -Dci.version=$version || update_failed "could not download semosscluster $version"
        require_path "/opt/semoss-artifacts/artifacts/cluster/semosscluster-$version/"
        cd /opt/semoss-artifacts/artifacts/cluster/semosscluster-$version && jar cf ../semosscluster-$version.jar * || update_failed "could not package semosscluster $version"

        # Replace the installed jar
        rm -f /opt/semosscluster.jar
        cp /opt/semoss-artifacts/artifacts/cluster/semosscluster-$version.jar /opt/semosscluster.jar

        echo "version=$latest_version" > /opt/semoss-artifacts/ver.txt
        echo "updated=$last_updated" >> /opt/semoss-artifacts/ver.txt
else
        echo "Semoss is already up to date"
fi
