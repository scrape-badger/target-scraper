#!/usr/bin/env bash
# Search Target products with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=lego'
