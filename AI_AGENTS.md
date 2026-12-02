# Jet Elation AI Tools for AI Agents

Eleven Apify Actors, one MCP connection. Give Claude, Cursor, VS Code, Codex, OpenCode, Gemini CLI, Cline, or your own agent access to:

- **3D asset search** across Poly Haven, ambientCG, and Sketchfab
- **Token safety** checks for EVM and Solana tokens
- **Public RPC benchmarking** for EVM chains: latency, ChainID, block lag, gas price, archive support
- **SVG icon and brand logo** search across Iconify, SVGL, and Simple Icons
- **WCAG design-system tokens** from brand colors: Tailwind 50-950 scales, accessible text/link colors, light/dark tokens, Fontsource font pairings, CSS variables, and Tailwind config
- **Supply-chain hazard** proximity alerts from USGS, NASA EONET, and GDACS
- **Startup name** availability across domains, npm, PyPI, GitHub, and more
- **CC0 public-domain art** from The Met, Cleveland Museum of Art, and the Art Institute of Chicago, with print-ready metadata
- **Business-day and FX settlement** for up to 20 countries, with T+N dates, UTC overlap, and ECB rates
- **Steam Deck game deals** with live player counts, review scores, and ProtonDB compatibility
- **Drone/UAV preflight safety** with altitude-aware wind, gusts, rain, visibility, daylight, NOAA Kp space weather, GO/CAUTION/NO_GO, and best flight windows

All eleven use limited permissions and return structured JSON for agents.

---

## One connection, eleven tools

```json
{
  "mcpServers": {
    "jet-elation-ai-tools": {
      "type": "http",
      "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"
    }
  }
}
```

The first connection opens Apify OAuth. No API token belongs in the config.

Clients that use a Bearer token instead of OAuth can add:

```json
{
  "headers": {
    "Authorization": "Bearer YOUR_APIFY_TOKEN"
  }
}
```

The museum-art Actor is public and included in the combined URL. Its tool returns only records that passed the museum-specific CC0 check.

The server also loads the run/storage tools needed to read results: `get-actor-run`, `get-dataset-items`, `get-key-value-store-record`, and `abort-actor-run`.

---

## Tools

| MCP tool | Use it for | Example prompt | Pricing |
|---|---|---|---|
| `jet_elation--unified-3d-pbr-asset-search` | 3D models, PBR textures, HDRIs, CC0/commercial license flags, direct download URLs | “Find a CC0 wooden chair 3D model with a direct glTF URL and commercial-use license. Return the top 3 with thumbnails and licenses.” | $0.005 per asset record |
| `jet_elation--multichain-token-safety-auditor` | EVM and Solana honeypot, rug-pull, mint/freeze authority, LP lock, holder concentration, liquidity risk | “Check this EVM token for honeypot and rug-pull risk: 0x… Return the 0–100 score and critical flags.” | $0.01 per token |
| `jet_elation--multichain-public-rpc-benchmarker` | Public EVM RPC latency, ChainID integrity, latest block, block lag, sync status, gas price, archive-node heuristic, and per-chain rank from chainid.network and custom URLs | “Find the fastest synced public RPC for Ethereum, Base, and Arbitrum. Show latency, ChainID, block lag, archive support, and gas price, ranked per chain.” | $0.003 per benchmarked RPC |
| `jet_elation--unified-svg-icons-and-brand-logos` | Raw SVG, recolored SVG, React TSX, data URIs, SPDX license signals | “Get the Stripe logo as a React TSX component in the official brand color, plus the raw SVG and license.” | $0.003 per icon |
| `jet_elation--wcag-design-system-token-generator` | WCAG 2.1/2.2 color scales, accessible text/link colors, light and dark theme tokens, Fontsource font pairing, CSS variables, Tailwind config | “Generate a WCAG AA design system from #2563EB for a SaaS dashboard. Include Tailwind shades, accessible link/button colors, fonts, CSS variables, and Tailwind config.” | $0.02 per design system |
| `jet_elation--global-hazard-supply-chain-radar` | Earthquakes, floods, cyclones, wildfires, volcanoes, droughts, landslides near factories, ports, and suppliers | “Which earthquakes, floods, or cyclones are within 300 km of Tokyo Port and 150 km of Rotterdam today? Return only orange/red alerts.” | $0.01 per hazard record |
| `jet_elation--startup-brand-domain-registry-auditor` | Domain availability via RDAP/DNS, npm, PyPI, crates.io, RubyGems, Docker Hub, GitHub, GitLab, Bluesky | “Check whether ‘veloxpulse’ is available as a .com/.io domain, npm package, PyPI package, GitHub org, and Bluesky handle. Return the Brand Readiness Score.” | $0.02 per candidate |
| `jet_elation--cc0-public-domain-museum-art-hub` | Verified CC0 artwork from The Met, Cleveland Museum of Art, and the Art Institute of Chicago, with preview, high-res, archival TIFF, aspect ratio, orientation, and print readiness | “Find a public-domain ukiyo-e wave image with a high-resolution JPEG and print-ready metadata. Prefer portrait orientation.” | $0.005 per artwork record |
| `jet_elation--global-business-day-fx-settlement` | Joint business days for up to 20 countries, T+N settlement date, UTC business-hour overlap, and ECB FX conversions with an auditable holiday/weekend breakdown | “What is T+2 for a USD 1,000 payment that must settle when JP, US, and GB are all open? Show blocking holidays and convert to JPY, EUR, and GBP.” | $0.005 per generated row |
| `jet_elation--steam-deck-deals-and-players-hub` | CheapShark sale prices, live Steam player counts and review scores, ProtonDB Steam Deck tiers, and a 0–100 Deck Value Score | “Find the best Steam Deck deals under $15 with at least a Gold ProtonDB rating. Return the top 5 by Deck Value Score with player counts and Steam links.” | $0.01 per game deal |
| `jet_elation--uav-drone-preflight-weather-gps-safety` | Hourly GO/CAUTION/NO_GO, effective wind at 10/80/120 m, gusts, rain, visibility, daylight, NOAA Kp, risk factors, and best contiguous GO windows | “Can I fly at Tokyo Bay tomorrow at 80 m with a 10 m/s wind limit and 13 m/s gust limit? Return the hourly GO/NO_GO verdicts, Kp risk, and best windows.” | $0.003 per flight slot |

Pricing is pay-per-event. Always fetch the current price from the Actor's `.md` page before the first paid run of a session.

---

## Tool routing: when to use which tool

| If the user asks for... | Use this tool |
|---|---|
| a 3D model, PBR texture, HDRI, CC0 asset, glTF/download URL | `jet_elation--unified-3d-pbr-asset-search` |
| “is this token safe?”, honeypot, rug pull, mint authority, LP lock | `jet_elation--multichain-token-safety-auditor` |
| the fastest public RPC, RPC latency, ChainID mismatch, block lag, archive node, gas price | `jet_elation--multichain-public-rpc-benchmarker` |
| an SVG icon, brand logo, React TSX icon, data URI | `jet_elation--unified-svg-icons-and-brand-logos` |
| a WCAG color palette, accessible link/button color, Tailwind scale, design tokens, CSS variables, or font pairing | `jet_elation--wcag-design-system-token-generator` |
| earthquakes/floods/cyclones near a site, supplier/port risk | `jet_elation--global-hazard-supply-chain-radar` |
| startup/product name, domain, npm/PyPI/GitHub availability | `jet_elation--startup-brand-domain-registry-auditor` |
| public-domain art, CC0 museum image, Met/Cleveland/AIC artwork, print-on-demand source | `jet_elation--cc0-public-domain-museum-art-hub` |
| joint business days, T+2/T+N settlement, cross-border holiday check, business-hour overlap, ECB FX rate | `jet_elation--global-business-day-fx-settlement` |
| Steam Deck deals, ProtonDB tier, cheap PC game, live player count, Deck Value Score | `jet_elation--steam-deck-deals-and-players-hub` |
| drone/UAV preflight weather, wind at altitude, gust, rain, visibility, Kp index, GO/NO_GO window | `jet_elation--uav-drone-preflight-weather-gps-safety` |

All eleven public tools are **read-only**: they fetch public data and write normalized results. They never write to upstream services, sign transactions, register domains, or send alerts.

---

## Example agent workflows

### 1. 3D asset retrieval for Blender, Unity, or Unreal

```text
Find a CC0 wooden chair 3D model with a direct glTF download URL.
Prefer Poly Haven. Return the top 3 with thumbnails, license, and polygon count if available.
```

The agent calls `jet_elation--unified-3d-pbr-asset-search` with:

```json
{
  "query": "wooden chair",
  "assetType": "models",
  "cc0Only": true,
  "maxResults": 5
}
```

Then it reads `downloads[].url` from the selected record.

### 2. Token safety before a trade

```text
Before I swap, check this token for honeypot, mint authority, LP lock,
top-10 holder concentration, and buy/sell tax. Give me the score and red flags.
```

### 3. React icon generation

```text
Get the Stripe logo as a React TSX component using the official brand color.
Include the raw SVG, license, and trademark notice.
```

### 4. Supply-chain risk check

```text
Which earthquakes, floods, or cyclones are within 300 km of Tokyo Port
and 150 km of our Rotterdam DC in the last 7 days?
Return only orange/red alerts, nearest first.
```

### 5. Startup name availability

```text
Check whether "veloxpulse" is available as a .com/.io domain, npm package,
PyPI package, GitHub org, and Bluesky handle. Return the Brand Readiness Score
and the exact evidence for each check.
```

### 6. Print-on-demand artwork sourcing

```text
Find a public-domain ukiyo-e wave image with a high-resolution JPEG.
Prefer portrait orientation. Include the museum page, aspect ratio, and
print-readiness label.
```

The agent calls `jet_elation--cc0-public-domain-museum-art-hub` with:

```json
{
  "query": "ukiyo-e wave",
  "orientation": "portrait",
  "maxResults": 10
}
```

Then it reads `highResImageUrl`, `archivalTiffUrl`, `printReadiness`, and `museumPageUrl` from the selected record.

### 7. Cross-border settlement date and FX

```text
Calculate T+2 for a USD 1,000 payment that must settle when Japan, the US,
and the UK are all open. Use 2026-12-24 as the trade date. Show every blocking
holiday in the next 14 days, the UTC business-hour overlap, and the ECB
conversion to JPY, EUR, and GBP.
```

The agent calls `jet_elation--global-business-day-fx-settlement` with:

```json
{
  "countryCodes": ["JP", "US", "GB"],
  "startDate": "2026-12-24",
  "horizonDays": 14,
  "settlementOffsetDays": 2,
  "targetCurrencies": ["JPY", "EUR", "GBP"],
  "amountToConvert": 1000
}
```

Then it reads `calculatedSettlementDate`, `jointBusinessDaysCount`, `blockedByCountries`, `utcOverlapWindowForBusinessHours`, and `fxConversion.rateEffectiveDate`.

### 8. Steam Deck deal hunting

```text
Find the cheapest Steam Deck deals under $15 with at least a Gold ProtonDB
rating. Prefer games with active players and strong review scores. Return the
top 5 by Deck Value Score with the Steam page and deal reference.
```

The agent calls `jet_elation--steam-deck-deals-and-players-hub` with:

```json
{
  "mode": "top_deals",
  "maxPriceUsd": 15,
  "minProtonTier": "gold_plus",
  "maxResults": 5
}
```

Then it reads `deckValueScore`, `protonDbTier`, `concurrentPlayers`, `steamPositivePct`, `steamStoreUrl`, and `cheapSharkRedirectUrl` from each record.

### 9. Drone preflight weather and GPS safety

```text
Can I fly a drone at Tokyo Bay tomorrow at 80 m with a 10 m/s wind limit and
13 m/s gust limit? Return GO/CAUTION/NO_GO by hour, the Kp risk, and the best
continuous GO windows. Do not allow night flight.
```

The agent calls `jet_elation--uav-drone-preflight-weather-gps-safety` with:

```json
{
  "locations": [
    { "name": "Tokyo Bay", "lat": 35.63, "lon": 139.77 }
  ],
  "forecastDays": 2,
  "flightAltitudeMeters": 80,
  "maxWindMs": 10,
  "maxGustMs": 13,
  "minVisibilityMeters": 3000,
  "allowNightFlight": false,
  "onlyGoWindows": true
}
```

Then it reads `flightStatus`, `effectiveWindMs`, `windGustMs`, `visibilityMeters`, `kpRiskLevel`, `riskFactors`, and `SUMMARY.locations[].bestFlightWindows`.

### 10. WCAG design-system generation

```text
Generate a WCAG AA design system from #2563EB for a SaaS dashboard.
Return the Tailwind 50-950 scale, accessible link and button colors,
the best Google Fonts/Fontsource pairing, CSS variables, and a Tailwind config.
```

The agent calls `jet_elation--wcag-design-system-token-generator` with:

```json
{
  "brandColors": ["#2563EB"],
  "uiStyle": "saas",
  "harmonyMode": "analogic",
  "targetWcagLevel": "AA",
  "requiredSubset": "latin"
}
```

Then it reads `lightThemeTokens.accessibleLinkHex`, `primaryForeground`, `tailwindScale50to950`, `accessibilityAudit.allChecksPassed`, `fontPairing.googleFontsCssUrl`, `cssVariablesSnippet`, and `tailwindConfigSnippet` from the record.

---

## REST API, SDK, and native tool calling

Not every agent is an MCP client. The same Actor input works through:

- **REST:** `POST https://api.apify.com/v2/acts/jet_elation~<actor>/run-sync-get-dataset-items`
- **JavaScript/Python:** `apify-client` with `maxTotalChargeUsd` / `max_total_charge_usd`
- **OpenAI/Anthropic:** prebuilt function schemas in [native-tools.json](native-tools.json)
- **OpenAPI:** `https://api.apify.com/v2/acts/jet_elation~<actor>/builds/default/openapi.json`

Full examples, retries, and cost caps: [API.md](API.md).

---

## Client setup

The hosted endpoint is Streamable HTTP and OAuth-first. One URL:

```text
https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator
```

| Client | Setup |
|---|---|
| **Claude Desktop** | Settings → Connectors → Add custom connector → paste URL |
| **Claude Code** | `claude mcp add --transport http jet-elation "<URL>"`, then `/mcp` |
| **Cursor** | `.cursor/mcp.json` → `mcpServers` entry with `url` |
| **VS Code** | `.vscode/mcp.json` → `servers` entry with `type: "http"` and `url` |
| **Codex CLI** | `codex mcp add jet-elation --url "<URL>"`, then `codex mcp login jet-elation` |
| **OpenCode** | `opencode mcp add jet-elation --global --url "<URL>"`, then `/mcps` |
| **Gemini CLI** | `gemini mcp add --transport http jet-elation "<URL>" --scope user` |
| **Cline** | `cline mcp add jet-elation "<URL>" --transport streamableHttp --yes` |

Full copy-paste configs and troubleshooting: [MCP_CLIENTS.md](MCP_CLIENTS.md).

### VS Code

VS Code uses a `servers` key, not `mcpServers`:

```json
{
  "servers": {
    "jet-elation-ai-tools": {
      "type": "http",
      "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"
    }
  }
}
```

For client-specific instructions, use the official configurator at [mcp.apify.com](https://mcp.apify.com).

### Local stdio

For clients that cannot use a remote MCP server:

```json
{
  "mcpServers": {
    "jet-elation-ai-tools": {
      "command": "npx",
      "args": [
        "-y",
        "@apify/actors-mcp-server@latest",
        "--tools",
        "jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety"
      ],
      "env": {
        "APIFY_TOKEN": "YOUR_APIFY_TOKEN"
      }
    }
  }
}
```

---

## Cost and safety

- Every Actor is **pay-per-event**. The agent should state the pricing model and a cost estimate before the first paid run of a session.
- Limit work with the Actor's own input (`maxResults`, `maxItems`, `candidateNames`, etc.). Those fields control how much work is done.
- Limit the bill with `maxTotalChargeUsd` in `callOptions` when using `call-actor`, or as a query parameter on the REST run endpoints. It is not an Actor input field.
- All eleven public Actors use **limited permissions**. None requires a browser, proxy, or API key for its upstream data sources.
- All eleven public tools are **read-only**. They never write to upstream services, sign transactions, register domains, or send alerts.
- Some MCP clients show Actor tools as **destructive** because the hosted Apify MCP server uses a conservative default for all Actor tools. For these eleven Actors that hint is not accurate; approve the specific tool after reviewing its input.
- Autonomous agents can use **Apify AGI prepaid tokens** (agentic payments) with the hosted MCP server, as long as the Actors keep limited permissions. The client's cost approval or auto-approve policy still applies.
- Token safety output is **not financial advice** and is not a formal smart-contract audit.
- Museum art records are CC0, but always verify the source page before commercial use.
- Steam prices, player counts, review totals, and ProtonDB tiers are point-in-time data; verify the store page before buying.
- Drone flight briefs are supplementary weather and space-weather intelligence, not an aviation clearance or a substitute for official briefings, NOTAMs, local rules, or the remote pilot's final judgment.

---

## Discovery

Agents can also find the Actors through the Apify MCP `search-actors` tool. Useful search terms:

- `polyhaven`, `ambientcg`, `sketchfab`, `3d model`, `hdri`, `pbr texture`
- `token safety`, `honeypot`, `rug pull`, `solana token`
- `svg icon`, `brand logo`, `iconify`, `simple icons`
- `WCAG color palette`, `accessible color`, `Tailwind tokens`, `design system`, `contrast checker`
- `supply chain risk`, `earthquake`, `flood`, `natural disaster`
- `startup name`, `domain availability`, `brand name checker`
- `public domain art`, `CC0 art`, `met museum`, `cleveland museum`, `art institute chicago`, `print on demand`
- `business day`, `T+2 settlement`, `joint business day`, `ECB FX`, `holiday calendar`, `payment settlement`
- `Steam Deck deals`, `steam deal`, `ProtonDB`, `game price`, `player count`, `Deck compatibility`
- `drone weather`, `UAV preflight`, `wind at 80m`, `Kp index`, `GPS drift`, `flight safety`, `GO NO_GO`

Actor markdown pages:

- https://apify.com/jet_elation/unified-3d-pbr-asset-search.md
- https://apify.com/jet_elation/multichain-token-safety-auditor.md
- https://apify.com/jet_elation/unified-svg-icons-and-brand-logos.md
- https://apify.com/jet_elation/wcag-design-system-token-generator.md
- https://apify.com/jet_elation/global-hazard-supply-chain-radar.md
- https://apify.com/jet_elation/startup-brand-domain-registry-auditor.md
- https://apify.com/jet_elation/cc0-public-domain-museum-art-hub.md
- https://apify.com/jet_elation/global-business-day-fx-settlement.md
- https://apify.com/jet_elation/steam-deck-deals-and-players-hub.md

Directory and registry status:

- **Official MCP Registry:** [published 1.4.0](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Matsuda681/jet-elation-ai-tools)
- **LobeHub:** [published 0.29.0](https://lobehub.com/mcp/matsuda681-jet-elation-ai-tools)
- **Cursor Directory:** [Add to Cursor](https://cursor.directory/plugins/jet-elation-ai-tools)
- **mcpservers.org:** [listed](https://mcpservers.org/servers/matsuda681/jet-elation-ai-tools)
- **Cline:** [submission #4302 pending](https://github.com/cline/mcp-marketplace/issues/4302)
- **mcp.directory:** submitted; queued for review
- **mcp.so:** submit the remote server URL at https://mcp.so/submit
- **Glama:** [listed and Healthy](https://glama.ai/mcp/connectors/io.github.Matsuda681/jet-elation-ai-tools)
- **PulseMCP:** submissions are temporarily paused; use the Official MCP Registry.
- **Smithery:** its MCP proxy/managed identity shut down on 2026-10-31; skip it.

See `directory-submissions.md` for prepared submission copy.

---

## Files

- `jet-elation-ai-tools.json` — combined MCP config
- `server.json` — Official MCP Registry manifest template
- `directory-submissions.md` — submission copy and checklist
- `launch-kit.md` — X/LinkedIn/Reddit copy, tutorial outline, and demo script
- `API.md` — REST, `apify-client`, OpenAI/Anthropic native tool calling, and cost caps
- `MCP_CLIENTS.md` — Claude, Cursor, VS Code, Codex, OpenCode, Gemini CLI, and Cline setup
- `native-tools.json` — generated OpenAI/Anthropic function schemas
- `test-mcp.mjs` — dependency-free Streamable HTTP MCP smoke test
