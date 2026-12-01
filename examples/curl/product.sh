#!/usr/bin/env bash
# Get product details with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/product.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/products-tcin

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/products/52699306" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
