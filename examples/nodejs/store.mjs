// Get store details with the ScrapeBadger Target Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/store.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/target/stores-store-id

const storeId = '1375';

const response = await fetch(`https://scrapebadger.com/v1/target/stores/${encodeURIComponent(storeId)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
