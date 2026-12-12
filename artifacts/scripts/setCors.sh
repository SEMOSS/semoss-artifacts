#!/bin/bash
# Enable CORS - activate using $ENABLE_CORS true
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ "${ENABLE_CORS}" = "true" ]; then
    sed -i '/<!--CORS_FILTER_FLAG/d' $TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml
    sed -i '/CORS_FILTER_FLAG_END-->/d' $TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml

    # Check if CORS_ALLOWED_ORIGINS is defined
    if [ -n "$CORS_ALLOWED_ORIGINS" ]; then
        # Setting CORS allowed origin: replaces the whole param-value after the cors.allowed.origins param-name
        sed -i "/<param-name>cors.allowed.origins<\/param-name>/,/<\/param-value>/ s#<param-value>.*</param-value>#<param-value>$(xml_value "$CORS_ALLOWED_ORIGINS")</param-value>#" $TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml
    fi

    # Check if CORS_SUPPORT_CREDENTIALS is defined
    if [ -n "$CORS_SUPPORT_CREDENTIALS" ]; then
        # Setting support credentials: replaces the whole param-value after the cors.support.credentials param-name
        sed -i "/<param-name>cors.support.credentials<\/param-name>/,/<\/param-value>/ s#<param-value>.*</param-value>#<param-value>$(xml_value "$CORS_SUPPORT_CREDENTIALS")</param-value>#" $TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml
    fi
else
    echo "CORS is not enabled, skipping..."
fi

