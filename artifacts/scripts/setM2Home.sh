. /opt/semoss-artifacts/artifacts/scripts/propValue.sh
if [ -z "${M2_HOME}" ]; then
	SCRIPT_M2_HOME=/opt/"$(ls /opt/ | grep "apache-maven")"
	echo "M2_HOME is $SCRIPT_M2_HOME"
        if [ -z "${SCRIPT_M2_HOME}" ]; then
                exit 1
        fi
else
	echo "M2_HOME is predefined at $M2_HOME"
	SCRIPT_M2_HOME="${M2_HOME}"
fi

sed -i "s@<localRepository>/path/to/local/repo</localRepository>@--><localRepository>$(xml_value "$CUSTOM_M2")</localRepository><!--@g" "$SCRIPT_M2_HOME/conf/settings.xml"
put_prop /opt/semosshome/RDF_Map.prop REPO_HOME "$CUSTOM_M2"
mkdir -p "$CUSTOM_M2"
