# REST API, SDK, and native tool calling

Eleven read-only Apify Actors, one API token, and the same JSON input whether you use REST, the Apify client, MCP, or a native function call.

- **Auth:** `Authorization: Bearer $APIFY_TOKEN` (or `?token=$APIFY_TOKEN`)
- **Base URL:** `https://api.apify.com/v2`
- **Cost cap:** `maxTotalChargeUsd` on the run endpoint or in the client call options
- **Read-only:** the Actors fetch public data and write normalized results. They never write to upstream services, sign transactions, register domains, or send alerts.

## Tools and OpenAPI specs

| Native function | Actor | OpenAPI |
|---|---|---|
| `search_3d_assets` | `jet_elation/unified-3d-pbr-asset-search` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~unified-3d-pbr-asset-search/builds/default/openapi.json) |
| `check_token_safety` | `jet_elation/multichain-token-safety-auditor` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~multichain-token-safety-auditor/builds/default/openapi.json) |
| `benchmark_evm_rpc` | `jet_elation/multichain-public-rpc-benchmarker` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~multichain-public-rpc-benchmarker/builds/default/openapi.json) |
| `search_svg_icons` | `jet_elation/unified-svg-icons-and-brand-logos` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~unified-svg-icons-and-brand-logos/builds/default/openapi.json) |
| `generate_design_system` | `jet_elation/wcag-design-system-token-generator` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~wcag-design-system-token-generator/builds/default/openapi.json) |
| `check_supply_chain_hazards` | `jet_elation/global-hazard-supply-chain-radar` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~global-hazard-supply-chain-radar/builds/default/openapi.json) |
| `check_startup_names` | `jet_elation/startup-brand-domain-registry-auditor` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~startup-brand-domain-registry-auditor/builds/default/openapi.json) |
| `search_public_domain_art` | `jet_elation/cc0-public-domain-museum-art-hub` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~cc0-public-domain-museum-art-hub/builds/default/openapi.json) |
| `calculate_business_days_fx` | `jet_elation/global-business-day-fx-settlement` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~global-business-day-fx-settlement/builds/default/openapi.json) |
| `search_steam_deck_deals` | `jet_elation/steam-deck-deals-and-players-hub` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~steam-deck-deals-and-players-hub/builds/default/openapi.json) |
| `check_drone_flight_weather` | `jet_elation/uav-drone-preflight-weather-gps-safety` | [openapi.json](https://api.apify.com/v2/acts/jet_elation~uav-drone-preflight-weather-gps-safety/builds/default/openapi.json) |

Machine-readable native schemas: [native-tools.json](native-tools.json).

## Minimal inputs

| Tool | Required input | Example |
|---|---|---|
| 3D Asset Search | `query` | `{"query":"wooden chair","assetType":"models","cc0Only":true,"maxResults":5}` |
| Token Safety | `tokenAddresses` | `{"tokenAddresses":["So11111111111111111111111111111111111111112","0x532f27101965dd16442E59d40670FaF5eBB142E4"]}` |
| Public RPC Benchmark | none | `{"chainIds":[1,8453,42161],"onlyAlive":true,"checkArchive":true,"includeGasPrice":true,"maxRpcsPerChain":20}` |
| SVG Icon Search | `query` | `{"query":"stripe","includeReactComponent":true}` |
| WCAG Design System | `brandColors` | `{"brandColors":["#2563EB"],"uiStyle":"saas","targetWcagLevel":"AA"}` |
| Supply Chain Risk | none | `{"watchLocations":[{"name":"Tokyo Port","lat":35.6329,"lon":139.7753,"radiusKm":300}],"onlyMatchingLocations":true}` |
| Startup Name Checker | `candidateNames` | `{"candidateNames":["veloxpulse","kurogane-ai"],"tlds":["com","ai","io"]}` |
| Public Domain Art Search | `query` | `{"query":"ukiyo-e wave","orientation":"portrait","maxResults":10}` |
| Business Day & FX Settlement | `countryCodes` | `{"countryCodes":["JP","US","GB"],"startDate":"2026-12-24","settlementOffsetDays":2,"targetCurrencies":["JPY","EUR","GBP"]}` |
| Steam Deck Deals | none | `{"mode":"top_deals","maxPriceUsd":15,"minProtonTier":"gold_plus","maxResults":5}` |
| Drone Flight Weather | `locations` | `{"locations":[{"name":"Tokyo Bay","lat":35.63,"lon":139.77}],"flightAltitudeMeters":80,"maxWindMs":10,"maxGustMs":13,"onlyGoWindows":true}` |

## Raw REST: synchronous run

`run-sync-get-dataset-items` starts the Actor, waits for completion, and returns the dataset items directly.

```bash
curl -sS -X POST \
  "https://api.apify.com/v2/acts/jet_elation~unified-3d-pbr-asset-search/run-sync-get-dataset-items" \
  -H "Authorization: Bearer $APIFY_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"query":"wooden chair","assetType":"models","cc0Only":true,"maxResults":5}'
```

For a hard cost cap, use the asynchronous run endpoint. The cap is a query parameter, not an Actor input field.

```bash
RUN_JSON=$(curl -sS -X POST \
  "https://api.apify.com/v2/acts/jet_elation~multichain-token-safety-auditor/runs?maxTotalChargeUsd=0.10" \
  -H "Authorization: Bearer $APIFY_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"tokenAddresses":["So11111111111111111111111111111111111111112"]}')

RUN_ID=$(echo "$RUN_JSON" | jq -r '.data.id')
DATASET_ID=$(echo "$RUN_JSON" | jq -r '.data.defaultDatasetId')

# Poll the run until it reaches a terminal state.
curl -sS "https://api.apify.com/v2/actor-runs/$RUN_ID" \
  -H "Authorization: Bearer $APIFY_TOKEN"

# Read the normalized records.
curl -sS "https://api.apify.com/v2/datasets/$DATASET_ID/items?clean=true" \
  -H "Authorization: Bearer $APIFY_TOKEN"
```

## JavaScript with `apify-client`

```bash
npm install apify-client
```

```js
import { ApifyClient } from "apify-client";

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const run = await client
  .actor("jet_elation/unified-3d-pbr-asset-search")
  .call(
    {
      query: "wooden chair",
      assetType: "models",
      cc0Only: true,
      maxResults: 5,
    },
    { maxTotalChargeUsd: 0.10 },
  );

const { items } = await client.dataset(run.defaultDatasetId).listItems();
console.log(items);
```

The same pattern works for every Actor: change the Actor ID and the input object.

```js
const tokenRun = await client
  .actor("jet_elation/multichain-token-safety-auditor")
  .call(
    {
      tokenAddresses: [
        "So11111111111111111111111111111111111111112",
        "0x532f27101965dd16442E59d40670FaF5eBB142E4",
      ],
    },
    { maxTotalChargeUsd: 0.05 },
  );

const { items: tokenReports } = await client
  .dataset(tokenRun.defaultDatasetId)
  .listItems();
```

```js
const rpcRun = await client
  .actor("jet_elation/multichain-public-rpc-benchmarker")
  .call(
    {
      chainIds: [1, 8453, 42161],
      onlyAlive: true,
      checkArchive: true,
      includeGasPrice: true,
      maxRpcsPerChain: 20,
    },
    { maxTotalChargeUsd: 0.10 },
  );

const { items: rpcBenchmarks } = await client
  .dataset(rpcRun.defaultDatasetId)
  .listItems();
```

```js
const artRun = await client
  .actor("jet_elation/cc0-public-domain-museum-art-hub")
  .call(
    {
      query: "ukiyo-e wave",
      orientation: "portrait",
      maxResults: 10,
    },
    { maxTotalChargeUsd: 0.10 },
  );

const { items: artworks } = await client
  .dataset(artRun.defaultDatasetId)
  .listItems();
```

```js
const designRun = await client
  .actor("jet_elation/wcag-design-system-token-generator")
  .call(
    {
      brandColors: ["#2563EB"],
      uiStyle: "saas",
      harmonyMode: "analogic",
      targetWcagLevel: "AA",
    },
    { maxTotalChargeUsd: 0.10 },
  );

const { items: designSystems } = await client
  .dataset(designRun.defaultDatasetId)
  .listItems();

console.log(designSystems[0].cssVariablesSnippet);
```

```js
const settlementRun = await client
  .actor("jet_elation/global-business-day-fx-settlement")
  .call(
    {
      countryCodes: ["JP", "US", "GB"],
      startDate: "2026-12-24",
      settlementOffsetDays: 2,
      targetCurrencies: ["JPY", "EUR", "GBP"],
      amountToConvert: 1000,
    },
    { maxTotalChargeUsd: 0.08 },
  );

const { items: settlementRows } = await client
  .dataset(settlementRun.defaultDatasetId)
  .listItems();
```

```js
const deckRun = await client
  .actor("jet_elation/steam-deck-deals-and-players-hub")
  .call(
    {
      mode: "top_deals",
      maxPriceUsd: 15,
      minProtonTier: "gold_plus",
      maxResults: 5,
    },
    { maxTotalChargeUsd: 0.10 },
  );

const { items: deckDeals } = await client
  .dataset(deckRun.defaultDatasetId)
  .listItems();
```

## Python with `apify-client`

```bash
pip install apify-client
```

```python
import os
from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run = client.actor("jet_elation/startup-brand-domain-registry-auditor").call(
    run_input={
        "candidateNames": ["veloxpulse", "kurogane-ai"],
        "tlds": ["com", "ai", "io"],
    },
    max_total_charge_usd=0.10,
)

for item in client.dataset(run.default_dataset_id).iterate_items():
    print(item)
```

## OpenAI native function calling

Use the `openai` array from `native-tools.json` as the `tools` parameter. The schemas are generated from each Actor's public OpenAPI input schema.

```js
import OpenAI from "openai";
import { readFileSync } from "node:fs";

const { openai: tools } = JSON.parse(
  readFileSync("./native-tools.json", "utf8"),
);

const openai = new OpenAI({ apiKey: process.env.OPENAI_API_KEY });

const response = await openai.chat.completions.create({
  model: "your-model",
  messages: [
    { role: "user", content: "Find a CC0 wooden chair 3D model with a glTF URL." },
  ],
  tools,
});
```

For the OpenAI Responses API, use the same function name, description, and parameters in the flat tool shape (`{ type: "function", name, description, parameters }`).

## Anthropic native tool use

Use the `anthropic` array from `native-tools.json` as the `tools` parameter.

```js
import Anthropic from "@anthropic-ai/sdk";
import { readFileSync } from "node:fs";

const { anthropic: tools } = JSON.parse(
  readFileSync("./native-tools.json", "utf8"),
);

const anthropic = new Anthropic({ apiKey: process.env.ANTHROPIC_API_KEY });

const response = await anthropic.messages.create({
  model: "your-model",
  max_tokens: 1024,
  messages: [
    { role: "user", content: "Check this token for honeypot and LP lock risk: 0x..." },
  ],
  tools,
});
```

## Executing a native tool call

Map the native function name to the Actor and call the REST endpoint. The following dispatcher is intentionally small; add retries and allowlists for production.

```js
const ACTORS = {
  search_3d_assets: "jet_elation~unified-3d-pbr-asset-search",
  check_token_safety: "jet_elation~multichain-token-safety-auditor",
  benchmark_evm_rpc: "jet_elation~multichain-public-rpc-benchmarker",
  search_svg_icons: "jet_elation~unified-svg-icons-and-brand-logos",
  generate_design_system: "jet_elation~wcag-design-system-token-generator",
  check_supply_chain_hazards: "jet_elation~global-hazard-supply-chain-radar",
  check_startup_names: "jet_elation~startup-brand-domain-registry-auditor",
  search_public_domain_art: "jet_elation~cc0-public-domain-museum-art-hub",
  calculate_business_days_fx: "jet_elation~global-business-day-fx-settlement",
  search_steam_deck_deals: "jet_elation~steam-deck-deals-and-players-hub",
  check_drone_flight_weather: "jet_elation~uav-drone-preflight-weather-gps-safety",
};

export async function runTool(name, args, maxTotalChargeUsd = 0.10) {
  const actor = ACTORS[name];
  if (!actor) throw new Error(`Unknown tool: ${name}`);

  const url = new URL(
    `https://api.apify.com/v2/acts/${actor}/run-sync-get-dataset-items`,
  );
  url.searchParams.set("maxTotalChargeUsd", String(maxTotalChargeUsd));

  const response = await fetch(url, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${process.env.APIFY_TOKEN}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(args),
  });

  if (!response.ok) {
    throw new Error(`Actor ${actor} failed: HTTP ${response.status}`);
  }
  return response.json();
}
```

## MCP

Use the hosted Apify MCP server if the client supports remote MCP:

```text
https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator
```

Setup examples for Claude, Cursor, VS Code, Codex CLI, OpenCode, Gemini CLI, and Cline are in [MCP_CLIENTS.md](MCP_CLIENTS.md).

## Cost control

- Set `maxTotalChargeUsd` on every run; it is the hard ceiling for pay-per-event charges.
- Limit work with the Actor's own inputs too: `maxResults`, `maxTokens`, `candidateNames`, `maxRpcsPerChain`, `onlyMatchingLocations`.
- A zero-result hazard check with `onlyMatchingLocations: true` is free.
- Fetch the current price from the Actor's `.md` page before the first paid run of a session.

## Errors and retries

- `400` / `422`: invalid input. Read the response body and fix the JSON; do not retry blindly.
- `401`: missing or expired `APIFY_TOKEN`.
- `403`: token lacks permission for the Actor or run.
- `429`: rate limited. Back off with jitter.
- `5xx`: transient platform/upstream error. Retry with exponential backoff and a cap.

## Links

- [MCP client setup](MCP_CLIENTS.md)
- [AI agent guide](AI_AGENTS.md)
- [LLM install guide](llms-install.md)
- [Official MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Matsuda681/jet-elation-ai-tools)
- [Apify profile](https://apify.com/jet_elation)
