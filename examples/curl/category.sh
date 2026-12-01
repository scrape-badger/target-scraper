#!/usr/bin/env bash
# Browse a category with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/category.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/category

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/category" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'category_id=5xt8r'
