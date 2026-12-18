curl --insecure \
  -u "elastic:elasticsearch" \
  -H 'Content-Type: application/json' \
  -X PUT "https://localhost:9200/books" \
  -d '{ "settings": { "number_of_replicas": 1, "index.number_of_shards": 2 } }'