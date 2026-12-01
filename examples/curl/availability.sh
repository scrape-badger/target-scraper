#!/usr/bin/env bash
# Check store stock near a ZIP code with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/availability.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/products-tcin-availability

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/products/52699306/availability" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'zip_code=55403'
