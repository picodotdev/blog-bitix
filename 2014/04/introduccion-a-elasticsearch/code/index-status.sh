curl --insecure \
  -u "elastic:elasticsearch" \
  -H 'Content-Type: application/json' \
  -X GET "https://localhost:9200/_cat/indices/books?v"