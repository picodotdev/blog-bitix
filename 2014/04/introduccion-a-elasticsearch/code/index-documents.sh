 curl --insecure \
    -u "elastic:elasticsearch" \
    -H 'Content-Type: application/x-ndjson' \
    -X POST "https://localhost:9200/books/_bulk?pretty&refresh=wait_for" \
    --data-binary @books-bulk.ndjson