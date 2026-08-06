#!/usr/bin/env bash
set -euo pipefail

URL="$(terraform output -raw alb_url)"

echo "Testing $URL"

for attempt in $(seq 1 12); do
  echo "Request $attempt"
  curl -fsS "$URL" | grep -E "Instance ID|Availability Zone" || true
  sleep 2
done
