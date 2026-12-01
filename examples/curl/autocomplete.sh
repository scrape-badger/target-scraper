#!/usr/bin/env bash
# Get search suggestions with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/autocomplete

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=lego st'
