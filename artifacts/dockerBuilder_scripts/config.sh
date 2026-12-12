os=$(uname)
case "$os" in
    *Windows* | Darwin)
        echo "Updating no link context.xml"
        cp context-no-link.xml $TOMCAT_HOME/conf/context.xml
        ;;
    *)
        echo "Updating with link context.xml"
        cp context-with-link.xml $TOMCAT_HOME/conf/context.xml
        ;;
esac