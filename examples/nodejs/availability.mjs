// Check store stock near a ZIP code with the ScrapeBadger Target Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/availability.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/products-tcin-availability

const tcin = '52699306';
const params = new URLSearchParams({
  zip_code: '55403',
});

const response = await fetch(`https://scrapebadger.com/v1/target/products/${encodeURIComponent(tcin)}/availability?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
