#!/bin/bash
# Enable the user exists filter - activate using $USER_EXISTS_FILTER true
if [ "${USER_EXISTS_FILTER}" = "true" ]; then
    sed -i '/<!--UserExistsFilter/d; /UserExistsFilter-->/d' $TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml
else
    echo "UserExistsFilter is not enabled, skipping..."
fi
