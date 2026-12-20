#The examples below use the linux command jq for encoding the XSLT to JSON for adding it into the curl command
#The package can be installed via yum install jq

#Update the stylesheet of the crosswalk from radar to oai_dc
XSLT_RADAR_DC=`cat Radar2OAI_DC_v9.1.xsl | jq -Rsa .`
printf "\n\nUpdate Crosswalk radar2oai_dc\n\n"
curl --noproxy '*' -H "X-API-Key: ${OAI_BACKEND_API_KEY:?export OAI_BACKEND_API_KEY first}" -X PUT -H 'Content-Type: application/json' -i '@@OAI_EXTERNAL_BACKEND_URL@@/crosswalk/Radar2OAI_DC_v09' --data '{"name":"Radar2OAI_DC_v09","formatFrom":"radar","formatTo":"oai_dc","xsltStylesheet":'"$XSLT_RADAR_DC"'}'

#The update changes the crosswalk only. To apply the new stylesheet to the items that exist,
#process the crosswalk. updateItemTimestamp=true gives every item a new datestamp, so that
#harvesters fetch the changed records; rebuild the search index afterwards (POST /reindex/start).
#curl --noproxy '*' -H "X-API-Key: ${OAI_BACKEND_API_KEY:?export OAI_BACKEND_API_KEY first}" -X PUT -i '@@OAI_EXTERNAL_BACKEND_URL@@/crosswalk/Radar2OAI_DC_v09/process?updateItemTimestamp=true'

#Progress of the processing
#curl --noproxy '*' -H "X-API-Key: ${OAI_BACKEND_API_KEY:?export OAI_BACKEND_API_KEY first}" -X GET '@@OAI_EXTERNAL_BACKEND_URL@@/crosswalk/status'
