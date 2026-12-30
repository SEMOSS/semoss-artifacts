#!/bin/bash
# Downloads the location database of user tracking, which turns the IP address of a login into its country, state and
# city. It is DB-IP City Lite, https://db-ip.com/db/download/ip-to-city-lite, free under CC BY 4.0: a page that shows
# these locations has to link to https://db-ip.com.
# runCS.sh runs this in the background, so it never holds up or stops the start. SEMOSS looks for the file at each login
# until it is there, and tracks logins without a location until then.

RDF=/opt/semosshome/RDF_Map.prop
FOLDER=/opt/semosshome/GeoIp2Artifacts
# the name SEMOSS looks for
FILE=$FOLDER/GeoLite2-City.mmdb

grep -Eiq '^USER_TRACKING_ENABLED[[:space:]=:]+true' "$RDF" || exit 0

# a mounted file, or the one of an earlier start
if [ -s "$FILE" ]; then
  echo "User tracking uses the location database in $FOLDER"
  exit 0
fi

# every month has its own file, which comes out on the 1st, so the month before is the second choice
YEAR=$(date +%Y)
MONTH=$(date +%m)
if [ "$MONTH" = "01" ]; then
  BEFORE=$((YEAR - 1))-12
else
  BEFORE=$YEAR-$(printf '%02d' $((${MONTH#0} - 1)))
fi

mkdir -p "$FOLDER"
for RELEASE in "$YEAR-$MONTH" "$BEFORE"; do
  URL=https://download.db-ip.com/free/dbip-city-lite-$RELEASE.mmdb.gz
  # the file gets its real name only when it is complete
  if curl -fsSL --connect-timeout 10 --max-time 600 -o "$FOLDER/download.mmdb.gz" "$URL" \
      && gunzip -f "$FOLDER/download.mmdb.gz" && mv -f "$FOLDER/download.mmdb" "$FILE"; then
    echo "Downloaded the location database of $RELEASE for user tracking"
    exit 0
  fi
done

rm -f "$FOLDER/download.mmdb.gz" "$FOLDER/download.mmdb"
echo "The location database could not be downloaded. User tracking stores logins without a location."
