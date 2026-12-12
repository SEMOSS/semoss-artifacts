. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${VIRUS_SCANNING_ENABLED}" ];
then
  echo "Virus Scanning Enabled is not defined"
else
  echo "Custom Virus Scanning Enabled is defined"
  put_prop /opt/semosshome/RDF_Map.prop VIRUS_SCANNING_ENABLED "$VIRUS_SCANNING_ENABLED"
fi

if [ -z "${VIRUS_SCANNING_METHOD}" ];
then
  echo "Custom Virus Scanning Method is not defined"
else
  echo "Custom Virus Scanning Method is defined"
  put_prop /opt/semosshome/RDF_Map.prop VIRUS_SCANNING_METHOD "$VIRUS_SCANNING_METHOD"
fi

if [ -z "${CLAMAV_SCANNING_PORT}" ];
then
  echo "Custom CLAMAV Scanning Port is not defined"
else
  echo "Custom CLAMAV Scanning Port is defined"
  put_prop /opt/semosshome/RDF_Map.prop CLAMAV_SCANNING_PORT "$CLAMAV_SCANNING_PORT"
fi

if [ -z "${CLAMAV_SCANNING_ADDRESS}" ];
then
  echo "Custom CLAMAV Scanning Address is not defined"
else
  echo "Custom CLAMAV Scanning Address is defined"
  put_prop /opt/semosshome/RDF_Map.prop CLAMAV_SCANNING_ADDRESS "$CLAMAV_SCANNING_ADDRESS"
fi

if [ -z "${CLAMAV_SCANNING_FS}" ];
then
  echo "Custom CLAMAV Scanning FS is not defined"
else
  echo "Custom CLAMAV Scanning FS is defined"
  put_prop /opt/semosshome/RDF_Map.prop CLAMAV_SCANNING_FS "$CLAMAV_SCANNING_FS"
fi

if [ -z "${VIRUSTOTAL_API_KEY}" ];
then
  echo "Custom Virus Total Api Key is not defined"
else
  echo "Custom Virus Total Api Key is defined"
  put_prop /opt/semosshome/RDF_Map.prop VIRUSTOTAL_API_KEY "$VIRUSTOTAL_API_KEY"
fi

if [ -z "${VIRUSTOTAL_USE_CERT}" ];
then
  echo "Custom Virus Total Use Cert is not defined"
else
  echo "Custom Virus Total Use Cert is defined"
  put_prop /opt/semosshome/RDF_Map.prop VIRUSTOTAL_USE_CERT "$VIRUSTOTAL_USE_CERT"
fi
