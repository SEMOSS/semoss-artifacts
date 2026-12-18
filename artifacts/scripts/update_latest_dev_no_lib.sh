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
        maven_unpack /opt/semoss-artifacts/artifacts/war -Dci.version=$version || update_failed "could not download the Monolith $version war"
        require_path "/opt/semoss-artifacts/artifacts/home/semoss*/"
        require_path "/opt/semoss-artifacts/artifacts/web/semoss*/"
        require_path "/opt/semoss-artifacts/artifacts/war/monolith-$version/WEB-INF/classes"
        require_path "/opt/semoss-artifacts/artifacts/war/monolith-$version/WEB-INF/lib/semoss-$version.jar"

        # Replace the installed version, keeping the libraries in WEB-INF/lib
        cd /opt/semosshome || update_failed "/opt/semosshome is missing"
        find . -maxdepth 1 \! -name 'db' \! -name 'semoss-artifacts' \! -name '.' \! -name '..' -exec rm -rf {} +
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/SemossWeb
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/Monolith/META-INF
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/Monolith/setAdmin
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/Monolith/startUpFail
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/Monolith/noUserFail
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/Monolith/share
        rm -rf $SCRIPT_TOMCAT_HOME/webapps/Monolith/WEB-INF/classes
        # Only the Semoss jar, semoss-<version>.jar: semoss-jdbc and the other libraries stay
        find $SCRIPT_TOMCAT_HOME/webapps/Monolith/WEB-INF/lib -type f -name 'semoss-[0-9]*.jar' -delete
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/SemossWeb
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/Monolith
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/Monolith/META-INF
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/Monolith/setAdmin
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/Monolith/startUpFail
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/Monolith/noUserFail
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/Monolith/share
        mkdir -p $SCRIPT_TOMCAT_HOME/webapps/Monolith/WEB-INF/classes
        cp -r /opt/semoss-artifacts/artifacts/home/semoss*/* /opt/semosshome
        cp -r /opt/semoss-artifacts/artifacts/web/semoss*/* $SCRIPT_TOMCAT_HOME/webapps/SemossWeb
        cp -r /opt/semoss-artifacts/artifacts/war/monolith-$version/META-INF/* $SCRIPT_TOMCAT_HOME/webapps/Monolith/META-INF
        cp -r /opt/semoss-artifacts/artifacts/war/monolith-$version/setAdmin/* $SCRIPT_TOMCAT_HOME/webapps/Monolith/setAdmin
        cp -r /opt/semoss-artifacts/artifacts/war/monolith-$version/startUpFail/* $SCRIPT_TOMCAT_HOME/webapps/Monolith/startUpFail
        cp -r /opt/semoss-artifacts/artifacts/war/monolith-$version/noUserFail/* $SCRIPT_TOMCAT_HOME/webapps/Monolith/noUserFail
        cp -r /opt/semoss-artifacts/artifacts/war/monolith-$version/share/* $SCRIPT_TOMCAT_HOME/webapps/Monolith/share
        cp -r /opt/semoss-artifacts/artifacts/war/monolith-$version/WEB-INF/classes/* $SCRIPT_TOMCAT_HOME/webapps/Monolith/WEB-INF/classes
        cp -r /opt/semoss-artifacts/artifacts/war/monolith-$version/WEB-INF/lib/semoss-$version.jar $SCRIPT_TOMCAT_HOME/webapps/Monolith/WEB-INF/lib
        cp -r /opt/semoss-artifacts/x/RDF_Map.prop /opt/semosshome 
        cp -r /opt/semoss-artifacts/x/social.properties /opt/semosshome
        #cp -r /opt/semoss-artifacts/x/log4j.prop /opt/semosshome 
        cp -r /opt/semoss-artifacts/x/web.xml $SCRIPT_TOMCAT_HOME/webapps/Monolith/WEB-INF 

        # RDF bugfix
        mv $SCRIPT_TOMCAT_HOME/webapps/Monolith/WEB-INF/lib/dsiutils-2.4.2.jar $SCRIPT_TOMCAT_HOME/lib

        echo "version=$latest_version" > /opt/semoss-artifacts/ver.txt
        echo "updated=$last_updated" >> /opt/semoss-artifacts/ver.txt
else
        echo "Semoss is already up to date"
fi
