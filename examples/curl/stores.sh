#!/usr/bin/env bash
# Find stores near a ZIP code with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/stores.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/stores

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/stores" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'zip_code=55403' \
  --data-urlencode 'limit=5'
