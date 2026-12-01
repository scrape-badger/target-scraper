#!/usr/bin/env bash
# Get store details with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/store.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/stores-store-id

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/stores/1375" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
