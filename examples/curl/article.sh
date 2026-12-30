#!/usr/bin/env bash
# The Hacker News Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/thehackernews/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://thehackernews.com/2026/12/critical-cacti-flaw-lets-attackers.html
