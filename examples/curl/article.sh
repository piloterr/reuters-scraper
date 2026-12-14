#!/usr/bin/env bash
# Reuters Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/reuters/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.reuters.com/technology/metas-instagram-facebook-whatsapp-down-thousands-us-users-downdetector-shows-2026-12-14/
