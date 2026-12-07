#!/usr/bin/env bash
set -euo pipefail

ops=${TOLLGATE_OPS_URL:-http://127.0.0.1:8081}
prometheus=${TOLLGATE_PROMETHEUS_URL:-http://127.0.0.1:9090}

promql() {
  curl --fail --silent --get --data-urlencode "query=$1" "$prometheus/api/v1/query" | jq -r '.data.result[0].value[1] // empty'
}

# Prometheus lags the gateway by up to one scrape interval: wait until it has every request the
# gateway has recorded, so the requests sent just before this check are included.
recorded=$(curl --fail --silent "$ops/metrics" | awk '/^tollgate_gateway_overhead_seconds_count/ { n += $NF } END { print n + 0 }')
if (( recorded == 0 )); then echo "no gateway overhead samples found" >&2; exit 1; fi
deadline=$((SECONDS + 30))
until [[ "$(promql 'sum(tollgate_gateway_overhead_seconds_count)' || true)" -ge "$recorded" ]] 2>/dev/null; do
  if (( SECONDS >= deadline )); then echo "Prometheus has not scraped all $recorded overhead samples" >&2; exit 1; fi
  sleep 1
done

# Cumulative buckets, not rate(): the stack is fresh, so this is the p99 over every request of the run.
# rate() over a short window returns NaN when no request falls inside it.
value=$(promql 'histogram_quantile(0.99, sum by (le) (tollgate_gateway_overhead_seconds_bucket))')
if [[ ! "$value" =~ ^[0-9.eE+-]+$ ]]; then echo "gateway overhead p99 is not a number: '${value}'" >&2; exit 1; fi
awk -v value="$value" 'BEGIN { if (value + 0 > 0.001) { printf "gateway overhead p99 %.6fs exceeds 1ms\n", value; exit 1 }; printf "gateway overhead p99 %.6fs\n", value }'
