"""Check store stock near a ZIP code with the ScrapeBadger Target Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/availability.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/products-tcin-availability
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

tcin = "52699306"

response = requests.get(
    f"https://scrapebadger.com/v1/target/products/{tcin}/availability",
    headers={"X-API-Key": API_KEY},
    params={
        "zip_code": "55403",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
