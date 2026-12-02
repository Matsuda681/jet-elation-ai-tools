# Jet Elation AI Tools

Eleven Apify Actors, one MCP server for AI agents. Connect once with Apify OAuth and let Claude, Cursor, VS Code, Codex, OpenCode, Gemini CLI, Cline, or your own agent use:

- 3D asset search across Poly Haven, ambientCG, and Sketchfab
- Token safety checks for EVM and Solana
- Public RPC benchmarking for EVM chains: latency, ChainID, block lag, gas price, archive support
- SVG icon and brand-logo generation
- WCAG-verified color palettes, design-system tokens, and Tailwind scales
- Supply-chain hazard proximity alerts
- Startup name and domain availability checks
- CC0 public-domain art search across The Met, Cleveland Museum of Art, and the Art Institute of Chicago
- Joint business days, T+N settlement dates, UTC overlap, and ECB FX rates for cross-border payments
- Steam Deck game deals with live player counts, reviews, and ProtonDB tiers
- Hourly drone/UAV flight weather and GPS space-weather safety: altitude-aware wind, GO/CAUTION/NO_GO, and best flight windows

## MCP configuration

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

For clients that use a Bearer token:

```json
{
  "headers": {
    "Authorization": "Bearer YOUR_APIFY_TOKEN"
  }
}
```

## Tools

| Tool | What it does |
|---|---|
| `jet_elation--unified-3d-pbr-asset-search` | 3D models, PBR textures, HDRIs, CC0 license flags, direct download URLs |
| `jet_elation--multichain-token-safety-auditor` | EVM/Solana honeypot, rug-pull, mint authority, LP lock, holder concentration |
| `jet_elation--multichain-public-rpc-benchmarker` | Public EVM RPC latency, ChainID, block lag, gas price, archive support, per-chain rank |
| `jet_elation--unified-svg-icons-and-brand-logos` | Raw SVG, recolored SVG, React TSX, data URIs, license signals |
| `jet_elation--wcag-design-system-token-generator` | WCAG 2.1/2.2 color scales, accessible text/link colors, light/dark tokens, font pairings, CSS variables, Tailwind config |
| `jet_elation--global-hazard-supply-chain-radar` | Earthquakes, floods, cyclones, wildfires near factories, ports, suppliers |
| `jet_elation--startup-brand-domain-registry-auditor` | Domain, npm, PyPI, GitHub, GitLab, Bluesky availability |
| `jet_elation--cc0-public-domain-museum-art-hub` | Verified CC0 artwork, high-res and archival TIFF URLs, print readiness, aspect ratio, orientation |
| `jet_elation--global-business-day-fx-settlement` | Joint business days, T+N settlement date, UTC business-hour overlap, ECB FX rates |
| `jet_elation--steam-deck-deals-and-players-hub` | CheapShark deals, live Steam players and reviews, ProtonDB Deck tiers, Deck Value Score |
| `jet_elation--uav-drone-preflight-weather-gps-safety` | Hourly GO/CAUTION/NO_GO, wind at 10/80/120 m, gusts, rain, visibility, daylight, NOAA Kp, best flight windows |

The server also loads `get-actor-run`, `get-dataset-items`, `get-key-value-store-record`, and `abort-actor-run` automatically.

## When to use

| If the user asks for... | Use... |
|---|---|
| a 3D model, PBR texture, HDRI, CC0 asset, glTF/download URL | `jet_elation--unified-3d-pbr-asset-search` |
| “is this token safe?”, honeypot, rug pull, mint authority, LP lock | `jet_elation--multichain-token-safety-auditor` |
| the fastest public RPC, RPC latency, ChainID mismatch, block lag, archive node, gas price | `jet_elation--multichain-public-rpc-benchmarker` |
| an SVG icon, brand logo, React TSX icon, data URI | `jet_elation--unified-svg-icons-and-brand-logos` |
| a WCAG color palette, accessible link/button color, Tailwind scale, design tokens, CSS variables, or font pairing | `jet_elation--wcag-design-system-token-generator` |
| earthquakes/floods/cyclones near a site, supplier/port risk | `jet_elation--global-hazard-supply-chain-radar` |
| startup/product name, domain, npm/PyPI/GitHub availability | `jet_elation--startup-brand-domain-registry-auditor` |
| public-domain art, CC0 museum image, Met/Cleveland/AIC artwork, print-on-demand source | `jet_elation--cc0-public-domain-museum-art-hub` |
| joint business days, T+2 settlement, holiday/weekend blockers, business-hour overlap, ECB FX | `jet_elation--global-business-day-fx-settlement` |
| Steam Deck deals, ProtonDB tier, cheap PC game, live player count | `jet_elation--steam-deck-deals-and-players-hub` |
| drone flight weather, UAV wind/gust limit, Kp index, GPS safety, best flight window | `jet_elation--uav-drone-preflight-weather-gps-safety` |

All eleven tools are **read-only**. They never write to upstream services, sign transactions, register domains, or send alerts.

Some MCP clients show Actor tools as **destructive** because the hosted Apify MCP server applies a conservative default to every Actor tool. For these eleven tools that hint is not accurate; approve the specific tool after reviewing its input.

## Client setup

| Client | Setup |
|---|---|
| **Claude Desktop** | Settings → Connectors → Add custom connector → paste the MCP URL |
| **Claude Code** | `claude mcp add --transport http jet-elation "<URL>"`, then `/mcp` |
| **Cursor** | [Add to Cursor](https://cursor.directory/plugins/jet-elation-ai-tools) or `.cursor/mcp.json` |
| **VS Code** | `.vscode/mcp.json` with `type: "http"` and the URL |
| **Codex CLI** | `codex mcp add jet-elation --url "<URL>"`, then `codex mcp login jet-elation` |
| **OpenCode** | `opencode mcp add jet-elation --global --url "<URL>"`, then `/mcps` |
| **Gemini CLI** | `gemini mcp add --transport http jet-elation "<URL>" --scope user` |
| **Cline** | `cline mcp add jet-elation "<URL>" --transport streamableHttp --yes` |

Full copy-paste configs: [MCP_CLIENTS.md](MCP_CLIENTS.md).

## REST API and native tool calling

- REST and `apify-client` examples: [API.md](API.md)
- OpenAI/Anthropic function schemas: [native-tools.json](native-tools.json)
- OpenAPI: `https://api.apify.com/v2/acts/jet_elation~<actor>/builds/default/openapi.json`
- MCP smoke test: `node test-mcp.mjs` with `APIFY_TOKEN` set

## Example prompts

```text
Find a CC0 wooden chair 3D model with a direct glTF URL and commercial-use license.

Check this EVM token for honeypot and rug-pull risk: 0x... Return the 0-100 score and critical flags.

Find the fastest synced public RPC for Ethereum, Base, and Arbitrum. Show latency, ChainID, block lag, archive support, and gas price, ranked per chain.

Get the Stripe logo as a React TSX component in the official brand color, plus the raw SVG and license.

Generate a WCAG AA design system from #2563EB for a SaaS dashboard. Include Tailwind 50-950 shades, accessible link and button colors, font pairings, CSS variables, and Tailwind config.

Which earthquakes, floods, or cyclones are within 300 km of Tokyo Port and 150 km of Rotterdam today?

Check whether "veloxpulse" is available as a .com/.io domain, npm package, PyPI package, GitHub org, and Bluesky handle.

Find a public-domain ukiyo-e wave image with a high-resolution JPEG, archival TIFF if available, and print-ready metadata.

Calculate T+2 for a USD 1,000 payment that must settle when Japan, the US, and the UK are all open. Show the blocking holidays, the UTC overlap, and the ECB conversion to JPY, EUR, and GBP.

Find the best Steam Deck deals under $15 with at least a Gold ProtonDB rating. Return the top 5 by Deck Value Score with current player counts and Steam links.

Can I fly a drone at Tokyo Bay tomorrow at 80 m? Use a 10 m/s wind limit and 13 m/s gust limit. Return GO/CAUTION/NO_GO by hour, the Kp risk, and the best continuous GO windows.
```

## Links

- Website: https://apify.com/jet_elation
- REST / SDK / native tools: [API.md](API.md)
- MCP client setup: [MCP_CLIENTS.md](MCP_CLIENTS.md)
- Native tool schemas: [native-tools.json](native-tools.json)
- Agent guide: [AI_AGENTS.md](AI_AGENTS.md)
- LLM install guide: [llms-install.md](llms-install.md)
- 3D: https://apify.com/jet_elation/unified-3d-pbr-asset-search.md
- Token: https://apify.com/jet_elation/multichain-token-safety-auditor.md
- Public RPC benchmark: https://apify.com/jet_elation/multichain-public-rpc-benchmarker.md
- SVG: https://apify.com/jet_elation/unified-svg-icons-and-brand-logos.md
- WCAG design tokens: https://apify.com/jet_elation/wcag-design-system-token-generator.md
- Hazard: https://apify.com/jet_elation/global-hazard-supply-chain-radar.md
- Startup: https://apify.com/jet_elation/startup-brand-domain-registry-auditor.md
- Museum art: https://apify.com/jet_elation/cc0-public-domain-museum-art-hub.md
- Business days / FX: https://apify.com/jet_elation/global-business-day-fx-settlement.md
- Steam Deck deals: https://apify.com/jet_elation/steam-deck-deals-and-players-hub.md
- Drone weather & GPS safety: https://apify.com/jet_elation/uav-drone-preflight-weather-gps-safety.md

## Registry

Published on the Official MCP Registry as [`io.github.Matsuda681/jet-elation-ai-tools@1.4.0`](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Matsuda681/jet-elation-ai-tools).

Live listings:

- [LobeHub](https://lobehub.com/mcp/matsuda681-jet-elation-ai-tools) — published `0.29.0`
- [mcpservers.org](https://mcpservers.org/servers/matsuda681/jet-elation-ai-tools)
- [Cursor Directory](https://cursor.directory/plugins/jet-elation-ai-tools) — Add to Cursor
- [Cline submission #4302](https://github.com/cline/mcp-marketplace/issues/4302) — pending review

This repository contains the manifest in `server.json`. If the repository owner changes, update the `name` and `repository` fields before publishing a new version.

> **Store status:** `wcag-design-system-token-generator` build 1.0.3 is deployed and included in the MCP URL. Its Apify Store publication is waiting for the account's daily publication quota to reset; the Actor is private until that `isPublic` flip completes.

See `directory-submissions.md` for the full submission checklist. Run `.\check-distribution.ps1` to check the Official MCP Registry, Glama, PulseMCP, mcp.so, and the eleven Apify Actors.

## Revenue check

Run `.\check-revenue.ps1` to summarize charged events and revenue from recent Actor runs. It also breaks revenue down by run origin: `MCP` (Apify MCP server), `APIFY_AI` (Apify AI), `API`, `CLI`, and others. The authoritative views are:

- **Revenue, costs, profit, users:** https://console.apify.com/actors/insights/analytics
- **Payout invoices and billing details:** https://console.apify.com/actors/insights/payouts

Your own test runs do not show as revenue; `eventUsage` is omitted for runs started by the Actor owner.

## Pricing

Pay-per-event. Current prices: 3D asset $0.005/record, token $0.01/token, public RPC $0.003/RPC, SVG $0.003/icon, WCAG design system $0.02/color, hazard $0.01/record, startup name $0.02/candidate, museum artwork $0.005/record, business-day/FX row $0.005/record, Steam Deck deal $0.01/record, drone flight slot $0.003/slot. See each Actor page for current pricing.
