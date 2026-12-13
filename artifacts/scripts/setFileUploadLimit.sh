. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

# FILE_UPLOAD_LIMIT is the old name of FILE_TRANSFER_LIMIT; still accepted
if [ -z "${FILE_TRANSFER_LIMIT}" ] && [ -n "${FILE_UPLOAD_LIMIT}" ];
then
echo "FILE_UPLOAD_LIMIT is deprecated, use FILE_TRANSFER_LIMIT"
FILE_TRANSFER_LIMIT="$FILE_UPLOAD_LIMIT"
fi

put_prop /opt/semosshome/RDF_Map.prop FILE_TRANSFER_LIMIT "$FILE_TRANSFER_LIMIT"
