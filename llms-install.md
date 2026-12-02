# Install Jet Elation AI Tools in Cline

This is a hosted remote MCP server. Add it to Cline as a remote MCP server:

```json
{
  "mcpServers": {
    "jet-elation-ai-tools": {
      "type": "streamableHttp",
      "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator",
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

Set `type` to `streamableHttp` explicitly. Cline falls back to legacy SSE when the type is omitted. For the CLI:

```bash
cline mcp add jet-elation \
  "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator" \
  --transport streamableHttp --yes
```

On first connection, complete Apify OAuth. No API key is required for OAuth clients.

## Tools

- `jet_elation--unified-3d-pbr-asset-search` — 3D models, PBR textures, HDRIs, CC0 license flags, direct download URLs
- `jet_elation--multichain-token-safety-auditor` — EVM/Solana honeypot, rug-pull, mint authority, LP lock, holder concentration
- `jet_elation--multichain-public-rpc-benchmarker` — latency, ChainID integrity, block lag, gas price, archive support, and health of public EVM RPC endpoints
- `jet_elation--unified-svg-icons-and-brand-logos` — raw SVG, recolored SVG, React TSX, data URIs, license signals
- `jet_elation--wcag-design-system-token-generator` — WCAG color scales, accessible text/link colors, light/dark tokens, font pairings, CSS variables, Tailwind config
- `jet_elation--global-hazard-supply-chain-radar` — earthquakes, floods, cyclones, wildfires near factories, ports, suppliers
- `jet_elation--startup-brand-domain-registry-auditor` — domain, npm, PyPI, GitHub, GitLab, Bluesky availability
- `jet_elation--cc0-public-domain-museum-art-hub` — verified CC0 artwork, high-res and archival TIFF URLs, print readiness, aspect ratio, orientation
- `jet_elation--global-business-day-fx-settlement` - joint business days, T+N settlement date, UTC overlap, ECB FX rates
- `jet_elation--steam-deck-deals-and-players-hub` - cheap PC game deals, live Steam players, ProtonDB tier, Deck Value Score
- `jet_elation--uav-drone-preflight-weather-gps-safety` - hourly GO/CAUTION/NO_GO drone flight safety from Open-Meteo winds, rain, visibility, daylight, and NOAA Kp space weather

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
| drone flight weather, UAV wind/gust/visibility, Kp index, GO/NO_GO window | `jet_elation--uav-drone-preflight-weather-gps-safety` |

All eleven tools are **read-only**.

## Example prompts

```text
Find a CC0 wooden chair 3D model with a direct glTF URL and commercial-use license.

Check this EVM token for honeypot and rug-pull risk: 0x... Return the 0-100 score and critical flags.

Find the fastest synced public RPC for Ethereum, Base, and Arbitrum. Show latency, ChainID, block lag, archive support, and gas price, ranked per chain.

Get the Stripe logo as a React TSX component in the official brand color, plus the raw SVG and license.

Generate a WCAG AA design system from #2563EB with Tailwind shades, accessible link and button colors, font pairings, CSS variables, and Tailwind config.

Which earthquakes, floods, or cyclones are within 300 km of Tokyo Port and 150 km of Rotterdam today?

Check whether "veloxpulse" is available as a .com/.io domain, npm package, PyPI package, GitHub org, and Bluesky handle.

Find a public-domain ukiyo-e wave image with a high-resolution JPEG and print-ready metadata.

Calculate T+2 for a USD 1,000 payment that must settle when Japan, the US, and the UK are all open. Show blocking holidays, the UTC overlap, and the ECB conversion to JPY, EUR, and GBP.

Find the best Steam Deck deals under $15 with at least a Gold ProtonDB rating. Return the top 5 by Deck Value Score with current player counts and Steam links.

Is it safe to fly a drone at Tokyo Bay tomorrow at 80 m, considering wind, gusts, visibility, and the Kp index?
```

## Pricing

Pay-per-event. Current prices: 3D asset $0.005/record, token $0.01/token, public RPC $0.003/RPC, SVG $0.003/icon, WCAG design system $0.02/color, hazard $0.01/record, startup name $0.02/candidate, museum artwork $0.005/record, business-day/FX row $0.005/record, Steam Deck deal $0.01/record, drone flight slot $0.003/slot. See each Actor page for current pricing.

Some clients show Actor tools as **destructive** because the hosted Apify MCP server uses a conservative default. These eleven tools are read-only; approve the specific tool after reviewing its input.

## More

- Full client setup (Claude, Cursor, VS Code, Codex, OpenCode, Gemini CLI, Cline): [MCP_CLIENTS.md](MCP_CLIENTS.md)
- REST API, SDK, and native tool calling: [API.md](API.md)
- OpenAI/Anthropic function schemas: [native-tools.json](native-tools.json)
