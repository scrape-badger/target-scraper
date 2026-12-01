#!/usr/bin/env bash
# Get product questions with the ScrapeBadger Target Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/questions.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/products-tcin-questions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/target/products/52699306/questions" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
