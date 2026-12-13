#Create Item for 10.5072-38238.xml
curl --noproxy '*' -H "X-API-Key: ${OAI_BACKEND_API_KEY:?export OAI_BACKEND_API_KEY first}" -v -X POST -H 'Content-Type: multipart/form-data' -i '@@OAI_EXTERNAL_BACKEND_URL@@/item'  -F "item={\"identifier\":\"10.5072/38238\",\"deleteFlag\":false,\"ingestFormat\":\"radar\"};type=application/json" -F content=@./10.5072-38238.xml
