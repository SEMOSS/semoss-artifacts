#!/bin/bash
# Send everyone who is not signed in to SAML - set $SAML_FILTER to sp, idp or none.
# sp turns on SpSamlFilter, where SEMOSS sends the identity provider a login request.
# idp turns on IdpSamlFilter, where the identity provider starts the login through its
# idpssoinit endpoint. none turns both off. Only one of them can be on, so turning
# one on turns the other off. Unset leaves web.xml as it is.
# $SAML_FILTER_COOKIE_DOMAIN sets the customDomain of both filters: a parent domain,
# such as example.com, whose subdomains then share one session cookie.
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh
WEB_XML=$TOMCAT_HOME/webapps/Monolith/WEB-INF/web.xml

if [ -n "${SAML_FILTER_COOKIE_DOMAIN}" ]; then
    if grep -q "<param-name>customDomain</param-name>" "$WEB_XML"; then
        # replaces the whole param-value after each customDomain param-name
        sed -i "/<param-name>customDomain<\/param-name>/,/<\/param-value>/ s#<param-value>.*</param-value>#<param-value>$(xml_value "$SAML_FILTER_COOKIE_DOMAIN")</param-value>#" "$WEB_XML"
        echo "SAML_FILTER_COOKIE_DOMAIN set to $SAML_FILTER_COOKIE_DOMAIN"
    else
        echo "SAML_FILTER_COOKIE_DOMAIN not set: $WEB_XML has no customDomain line"
    fi
fi

if [ -z "${SAML_FILTER}" ]; then
    echo "SAML_FILTER is not set, skipping..."
    exit 0
fi

# Each filter sits between its own START and END markers. On, both markers are whole
# comments and the filter between them is live XML; off, they open and close one
# comment around the filter. Each change matches only the other state, so a run that
# finds the filter already on or off changes nothing.
turn_on() {
    sed -i -e "s|<!--$1_START[[:space:]]*\$|<!--$1_START-->|" \
        -e "s|^\([[:space:]]*\)$1_END-->|\1<!--$1_END-->|" "$WEB_XML"
}
turn_off() {
    sed -i -e "s|<!--$1_START-->|<!--$1_START|" \
        -e "s|<!--$1_END-->|$1_END-->|" "$WEB_XML"
}

for flag in IDP_SSO_FILTER_FLAG SP_SSO_FILTER_FLAG; do
    if ! grep -q "<!--${flag}_START" "$WEB_XML" || ! grep -q "${flag}_END-->" "$WEB_XML"; then
        echo "SAML_FILTER not set: $WEB_XML has no ${flag} markers"
        exit 1
    fi
done

choice=$(printf '%s' "$SAML_FILTER" | tr '[:upper:]' '[:lower:]')
case "$choice" in
    sp)
        turn_off IDP_SSO_FILTER_FLAG
        turn_on SP_SSO_FILTER_FLAG
        ;;
    idp)
        turn_off SP_SSO_FILTER_FLAG
        turn_on IDP_SSO_FILTER_FLAG
        ;;
    none)
        turn_off IDP_SSO_FILTER_FLAG
        turn_off SP_SSO_FILTER_FLAG
        ;;
    *)
        echo "SAML_FILTER not set: use sp, idp or none, not $SAML_FILTER"
        exit 1
        ;;
esac
echo "SAML_FILTER set to $choice"
