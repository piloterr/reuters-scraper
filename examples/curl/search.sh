#!/usr/bin/env bash
# Reuters Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/reuters/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=instagram
