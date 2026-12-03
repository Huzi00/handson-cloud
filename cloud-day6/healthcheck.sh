for URL in https://example.com https://example.com https://example.com/nonexistent-page-test https://example.com/nonexistent-page-test https://nonexistent.invalid https://nonexistent.invalid; do
    CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
    if [ "$CODE" = "200" ]; then
        echo "HEALTHY ($CODE): $URL"
    else
        echo "UNHEALTHY ($CODE): $URL"
    fi
done