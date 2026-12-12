. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

put_prop /opt/semosshome/RDF_Map.prop SAMESITE_COOKIE "$SAMESITE_COOKIE"
sed -i "s@sameSiteCookies=\".*\"@sameSiteCookies=\"$(xml_value "$SAMESITE_COOKIE")\"@g" $TOMCAT_HOME/conf/context.xml
