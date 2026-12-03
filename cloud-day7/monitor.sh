probe_endpoint() {
    local target="$1"
    local ts=$(date "+%Y-%m-%d %H:%M:%S")
    local code=$(curl -s -o /dev/null -w "%{http_code}" "$target")

    if [ "$code" = "200" ]; then
        line="[$ts] OK ($code): $target"
    else
        line="[$ts] FAIL ($code): $target"
    fi
    echo "$line"
    echo "$line" >> monitor.log
}

for URL in https://example.com https://example.com/nonexistent-page-test https://nonexistent.invalid; do
    probe_endpoint "$URL"
done