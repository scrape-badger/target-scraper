#!/usr/bin/env bash
# Get product reviews with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/products-tcin-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/products/52699306/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
