#!/bin/bash
. /opt/semoss-artifacts/artifacts/scripts/mavenUnpack.sh

if [ -z "${TOMCAT_HOME}" ]; then
	# TOMCAT_HOME is normally exported by the Dockerfile; discover it otherwise
	SCRIPT_TOMCAT_HOME=$(ls -d /opt/apache-tomcat-*/ 2>/dev/null | sort -V | tail -n 1)
	SCRIPT_TOMCAT_HOME="${SCRIPT_TOMCAT_HOME%/}"
	if [ -n "$SCRIPT_TOMCAT_HOME" ]
	then
		echo "Directory $SCRIPT_TOMCAT_HOME exists."
		echo "TOMCAT_HOME is $SCRIPT_TOMCAT_HOME"
	else
		echo "No Tomcat installation has been found"
	fi
else
	echo "TOMCAT_HOME is predefined at $TOMCAT_HOME"
	SCRIPT_TOMCAT_HOME="${TOMCAT_HOME}"
fi


# FIPS 140-3 variant selection.
#
# Off by default. Enable with the environment variable SEMOSS_FIPS=true or by
# passing --fips.
#
# Each Monolith deploy build publishes the WEB-INF/lib payload under two
# classifiers of the same version: "libraries", and "libraries-fips" with
# BouncyCastle omitted because the -fips container supplies the validated
# bc-fips on the system classloader. Both variants use the same war (its
# WEB-INF/lib carries only semoss-<ver>*), which has no classifier.
#
# Selecting the tomcat -fips base WITHOUT this would pull the standard tarball,
# putting a second copy of the -fips jars in WEB-INF/lib beside the container's
# bc-fips on the system classloader: two copies of org.bouncycastle.* across two
# classloaders. That boots cleanly and is quietly non-compliant.
for arg in "$@"; do
	if [ "$arg" = "--fips" ]; then
		SEMOSS_FIPS=true
	fi
done

if [ "${SEMOSS_FIPS}" = "true" ]; then
	echo "FIPS mode: resolving the libraries-fips classifier"
	MONOLITH_CLASSIFIER_ARGS="-Dmonolith.lib.classifier=libraries-fips"
else
	MONOLITH_CLASSIFIER_ARGS=""
fi

latest_version=`curl -L -s "https://oss.sonatype.org/content/repositories/public/org/semoss/monolith/maven-metadata.xml" | grep "<latest>.*</latest>" | sed -e "s#\(.*\)\(<latest>\)\(.*\)\(</latest>\)\(.*\)#\3#g"`
last_updated=`curl -L -s "https://oss.sonatype.org/content/repositories/public/org/semoss/monolith/maven-metadata.xml" | grep "<lastUpdated>.*</lastUpdated>" | sed -e "s#\(.*\)\(<lastUpdated>\)\(.*\)\(</lastUpdated>\)\(.*\)#\3#g"`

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
        rm -rf /opt/semoss-artifacts/artifacts/home/semoss*
        rm -rf /opt/semoss-artifacts/artifacts/web/semoss*
        rm -rf /opt/semoss-artifacts/artifacts/war/monolith*
        rm -rf /opt/semoss-artifacts/artifacts/lib/monolith*
        rm -rf /root/.m2/repository/org/semoss

        # Download and check every artifact before the installed version is removed
        echo "Updating to version.. $version"
        maven_unpack /opt/semoss-artifacts/artifacts/home -Dci.version=$version || update_failed "could not download semosshome $version"
        maven_unpack /opt/semoss-artifacts/artifacts/web -Dci.version=$version || update_failed "could not download SemossWeb $version"
        maven_unpack /opt/semoss-artifacts/artifacts/war -Dci.version=$version $MONOLITH_CLASSIFIER_ARGS || update_failed "could not download the Monolith $version war"
        maven_unpack /opt/semoss-artifacts/artifacts/lib -Dci.version=$version $MONOLITH_CLASSIFIER_ARGS || update_failed "could not download the Monolith $version libraries"
        require_path "/opt/semoss-artifacts/artifacts/home/semoss*/"
        require_path "/opt/semoss-artifacts/artifacts/web/semoss*/"
        require_path "/opt/semoss-artifacts/artifacts/war/monolith*/WEB-INF/classes"
        require_path "/opt/semoss-artifacts/artifacts/war/monolith*/WEB-INF/lib/semoss-*.jar"
        require_path "/opt/semoss-artifacts/artifacts/lib/monolith*/WEB-INF/lib/*.jar"

        # Replace the installed version
        cd /opt/semosshome || update_failed "/opt/semosshome is missing"
        find . -maxdepth 1 \! -name 'db' \! -name 'semoss-artifacts' \! -name '.' \! -name '..' -exec rm -rf {} +
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/SemossWeb
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/Monolith
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/SemossWeb
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/Monolith
        cp -r /opt/semoss-artifacts/artifacts/home/semoss*/* /opt/semosshome
        cp -r /opt/semoss-artifacts/artifacts/web/semoss*/* $SCRIPT_TOMCAT_HOME/webapps/SemossWeb
        cp -r /opt/semoss-artifacts/artifacts/war/monolith*/* $SCRIPT_TOMCAT_HOME/webapps/Monolith
        cp -r /opt/semoss-artifacts/artifacts/lib/monolith*/* $SCRIPT_TOMCAT_HOME/webapps/Monolith
        cp -r /opt/semoss-artifacts/x/RDF_Map.prop /opt/semosshome
        cp -r /opt/semoss-artifacts/x/social.properties /opt/semosshome
        cp -r /opt/semoss-artifacts/x/log4j2.xml /opt/semosshome 
        cp -r /opt/semoss-artifacts/x/web.xml $SCRIPT_TOMCAT_HOME/webapps/Monolith/WEB-INF 

        # Remove the downloads once they are installed
        rm -rf /opt/semoss-artifacts/artifacts/home/semoss*
        rm -rf /opt/semoss-artifacts/artifacts/home/target
        rm -rf /opt/semoss-artifacts/artifacts/web/semoss*
        rm -rf /opt/semoss-artifacts/artifacts/web/target
        rm -rf /opt/semoss-artifacts/artifacts/war/monolith*
        rm -rf /opt/semoss-artifacts/artifacts/war/target
        rm -rf /opt/semoss-artifacts/artifacts/lib/monolith*
        rm -rf /opt/semoss-artifacts/artifacts/lib/target

        echo "version=$latest_version" > /opt/semoss-artifacts/ver.txt
        echo "updated=$last_updated" >> /opt/semoss-artifacts/ver.txt
else
        echo "Semoss is already up to date"
fi
