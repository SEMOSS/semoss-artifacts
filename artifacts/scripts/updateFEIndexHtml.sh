. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

# the module the front end packages send their calls to: FE_ROUTE, or Monolith when it is not set
MODULE="${FE_ROUTE:-Monolith}"

# Loop through all folders in packages directory
for package_dir in $TOMCAT_HOME/webapps/SemossWeb/packages/*/; do
    if [ -d "$package_dir" ] && [ -f "$package_dir/dist/index.html" ] && [ "$(basename "$package_dir")" != "legacy" ]; then
        echo "Processing $(basename "$package_dir")"
        # one semoss-env tag per page: a run deletes the tag an earlier run added before it adds its own
        sed -i '/<script id="semoss-env"/d' "$package_dir/dist/index.html"
        sed -i "/<head>/a\        <script id=\"semoss-env\" type=\"application/json\">{\"MODULE\":\"$(json_value "$MODULE")\"}</script>" "$package_dir/dist/index.html"
    fi
done