# Sourced by the update_latest_*.sh scripts, which download a SEMOSS version with Maven and install it in Tomcat
# and /opt/semosshome. They download and check every artifact before they remove the installed version, so an
# update that cannot finish its downloads ends with the installed version still in place.

# maven_unpack DIR MAVEN_ARGS...: runs mvn clean install in DIR, whose pom downloads one SEMOSS artifact and
# unpacks it beside the pom.
# - a download can be cut off partway, so it tries 3 times, 15 seconds apart
# - returns 1 when all 3 tries fail
maven_unpack() {
  local mu_dir mu_try
  mu_dir=$1
  shift
  for mu_try in 1 2 3; do
    if (cd "$mu_dir" && mvn clean install "$@"); then
      return 0
    fi
    echo "Maven build in $mu_dir failed on try $mu_try of 3"
    if [ "$mu_try" -lt 3 ]; then
      sleep 15
    fi
  done
  return 1
}

# require_path PATTERN: ends the update unless PATTERN, a path that can hold * wildcards, matches a file or
# folder. The scripts check the unpacked artifacts with it before they install them.
require_path() {
  local rp_match
  for rp_match in $1; do
    if [ -e "$rp_match" ]; then
      return 0
    fi
  done
  update_failed "$1 is missing from the download"
}

# update_failed MESSAGE: prints MESSAGE and ends the update with exit code 1, which also fails a Docker build
# that runs the update.
update_failed() {
  echo "Update failed: $1" >&2
  exit 1
}
