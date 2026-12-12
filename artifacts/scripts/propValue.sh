# Sourced by the scripts that write settings into RDF_Map.prop, social.properties and the smss files, and by
# the scripts that write values into the XML, HTML and JS files of Tomcat and the front end.

# prop_value VALUE: VALUE as sed needs it to write it to one of those files, so SEMOSS reads back what was typed.
# - sed gives & \ and its delimiter a meaning of their own
# - Java reads \\ in these files as one \, and skips a = or : at the start of a value
# - a value escaped by hand, with \& \@ \| or \\\\ in it, goes to sed as it is
prop_value() {
  if printf '%s' "$1" | grep -Eq '\\[&@|]|\\{4}'; then
    printf '%s' "$1"
  else
    printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/^[=:]/\\&/' -e 's/[\\&@|:]/\\&/g'
  fi
}

# put_prop FILE KEY VALUE: sets KEY to VALUE in the properties file FILE, as the line KEY<tab>VALUE.
# - a line is KEY's line when KEY is followed by whitespace, = or :, or ends the line, so the line of a longer
#   key (FRAME_SIZE_LIMIT_NATIVE for FRAME_SIZE_LIMIT) and a commented-out line keep their text
# - it only updates lines that are there: every key a script sets has a line in its template (x/RDF_Map.prop,
#   x/social.properties or the smss files semosshome ships), so a new key goes into the template first
put_prop() {
  local pp_line
  pp_line="^$(printf '%s' "$2" | sed -e 's/\./\\./g')\([[:space:]=:].*\)\?\$"
  if grep -q "$pp_line" "$1"; then
    sed -i "s@${pp_line}@$2\t$(prop_value "$3")@" "$1"
  else
    echo "$2 not set: $1 has no $2 line"
  fi
}

# sed_value VALUE: VALUE as the replacement of a sed s command needs it, with any of the delimiters @ | : # /.
# Use it alone for text that goes into a file as code, such as a JS expression.
sed_value() {
  printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/[&@|:#/]/\\&/g'
}

# xml_value VALUE: VALUE for the text or a quoted attribute of an XML file (web.xml, server.xml, context.xml,
# settings.xml): & < > " and ' become entities, so the file stays well formed, then sed_value escapes it.
xml_value() {
  sed_value "$(printf '%s' "$1" | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' -e 's/"/\&quot;/g' -e "s/'/\\&apos;/g")"
}

# js_value VALUE: VALUE for a quoted JavaScript string (app.constants.js, the login page redirect): \ ' and " get a
# backslash, so the string reads back as VALUE whichever quote it uses, then sed_value escapes it.
js_value() {
  sed_value "$(printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e "s/['\"]/\\\\&/g")"
}

# json_value VALUE: VALUE for a JSON string in an HTML script tag (the semoss-env tag): \ and " get a backslash and
# < becomes \u003c, so the tag stays valid JSON and its text never closes the script, then sed_value escapes it.
json_value() {
  sed_value "$(printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/</\\u003c/g')"
}
