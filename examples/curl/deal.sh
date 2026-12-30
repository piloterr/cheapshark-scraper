#!/usr/bin/env bash
# CheapShark Deal API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./deal.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/cheapshark/deal" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=dPa6mWDMGSef4%2FAdNuQBsxOHDUbNZ3ttlethrFug6DQ%3D
