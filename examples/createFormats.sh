#The schemaNamespace and schemaLocation of a format are what OAI-PMH announces in
#ListMetadataFormats. The records of the format must use the same values: the namespace of
#their root element, and the pair "schemaNamespace schemaLocation" in its xsi:schemaLocation.
#For oai_dc both values are fixed by OAI-PMH (http, not https).

#Create OAI_DC Format
printf "\n\nCreate Format oai_dc\n\n"
curl --noproxy '*' -H "X-API-Key: ${OAI_BACKEND_API_KEY:?export OAI_BACKEND_API_KEY first}" -X POST -H 'Content-Type: application/json' -i '@@OAI_EXTERNAL_BACKEND_URL@@/format' --data '{"metadataPrefix":"oai_dc","schemaLocation":"http://www.openarchives.org/OAI/2.0/oai_dc.xsd","schemaNamespace":"http://www.openarchives.org/OAI/2.0/oai_dc/","identifierXpath":"/identifier"}'

#Create RADAR Format
printf "\n\nCreate Format radar\n\n"
curl --noproxy '*' -H "X-API-Key: ${OAI_BACKEND_API_KEY:?export OAI_BACKEND_API_KEY first}" -X POST -H 'Content-Type: application/json' -i '@@OAI_EXTERNAL_BACKEND_URL@@/format' --data '{"metadataPrefix":"radar","schemaLocation":"https://radar-service.eu/schemas/descriptive/radar/v09/radar-dataset/","schemaNamespace":"http://radar-service.eu/schemas/descriptive/radar/v09/radar-dataset","identifierXpath":""}'

#Create Datacite Format
printf "\n\nCreate Format datacite\n\n"
curl --noproxy '*' -H "X-API-Key: ${OAI_BACKEND_API_KEY:?export OAI_BACKEND_API_KEY first}" -X POST -H 'Content-Type: application/json' -i '@@OAI_EXTERNAL_BACKEND_URL@@/format' --data '{"metadataPrefix":"datacite","schemaLocation":"https://schema.datacite.org/meta/kernel-4.4/metadata.xsd","schemaNamespace":"http://datacite.org/schema/kernel-4","identifierXpath":""}'

#Read all formats
#curl --noproxy '*' -H "X-API-Key: ${OAI_BACKEND_API_KEY:?export OAI_BACKEND_API_KEY first}" -X GET '@@OAI_EXTERNAL_BACKEND_URL@@/format'
