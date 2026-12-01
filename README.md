# Jet Elation AI Tools

Five Apify Actors, one MCP server for AI agents. Connect once with Apify OAuth and let Claude, Cursor, VS Code, Cline, or your own agent use:

- 3D asset search across Poly Haven, ambientCG, and Sketchfab
- Token safety checks for EVM and Solana
- SVG icon and brand-logo generation
- Supply-chain hazard proximity alerts
- Startup name and domain availability checks

## MCP configuration

```json
{
  "mcpServers": {
    "jet-elation-ai-tools": {
      "type": "http",
      "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor"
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
| `jet_elation--unified-svg-icons-and-brand-logos` | Raw SVG, recolored SVG, React TSX, data URIs, license signals |
| `jet_elation--global-hazard-supply-chain-radar` | Earthquakes, floods, cyclones, wildfires near factories, ports, suppliers |
| `jet_elation--startup-brand-domain-registry-auditor` | Domain, npm, PyPI, GitHub, GitLab, Bluesky availability |

The server also loads `get-actor-run`, `get-dataset-items`, `get-key-value-store-record`, and `abort-actor-run` automatically.

## When to use

| If the user asks for... | Use... |
|---|---|
| a 3D model, PBR texture, HDRI, CC0 asset, glTF/download URL | `jet_elation--unified-3d-pbr-asset-search` |
| “is this token safe?”, honeypot, rug pull, mint authority, LP lock | `jet_elation--multichain-token-safety-auditor` |
| an SVG icon, brand logo, React TSX icon, data URI | `jet_elation--unified-svg-icons-and-brand-logos` |
| earthquakes/floods/cyclones near a site, supplier/port risk | `jet_elation--global-hazard-supply-chain-radar` |
| startup/product name, domain, npm/PyPI/GitHub availability | `jet_elation--startup-brand-domain-registry-auditor` |

All five tools are **read-only**. They never write to upstream services, sign transactions, register domains, or send alerts.

## Example prompts

```text
Find a CC0 wooden chair 3D model with a direct glTF URL and commercial-use license.

Check this EVM token for honeypot and rug-pull risk: 0x... Return the 0-100 score and critical flags.

Get the Stripe logo as a React TSX component in the official brand color, plus the raw SVG and license.

Which earthquakes, floods, or cyclones are within 300 km of Tokyo Port and 150 km of Rotterdam today?

Check whether "veloxpulse" is available as a .com/.io domain, npm package, PyPI package, GitHub org, and Bluesky handle.
```

## Links

- Website: https://apify.com/jet_elation
- 3D: https://apify.com/jet_elation/unified-3d-pbr-asset-search.md
- Token: https://apify.com/jet_elation/multichain-token-safety-auditor.md
- SVG: https://apify.com/jet_elation/unified-svg-icons-and-brand-logos.md
- Hazard: https://apify.com/jet_elation/global-hazard-supply-chain-radar.md
- Startup: https://apify.com/jet_elation/startup-brand-domain-registry-auditor.md

## Registry

Published on the Official MCP Registry as [`io.github.Matsuda681/jet-elation-ai-tools`](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Matsuda681/jet-elation-ai-tools).

This repository contains the manifest in `server.json`. If the repository owner changes, update the `name` and `repository` fields before publishing a new version.

See `directory-submissions.md` for the full submission checklist. Run `.\check-distribution.ps1` to check the Official MCP Registry, Glama, PulseMCP, mcp.so, and the five Apify Actors.

## Revenue check

Run `.\check-revenue.ps1` to summarize charged events and revenue from recent Actor runs. It also breaks revenue down by run origin: `MCP` (Apify MCP server), `APIFY_AI` (Apify AI), `API`, `CLI`, and others. The authoritative views are:

- **Revenue, costs, profit, users:** https://console.apify.com/actors/insights/analytics
- **Payout invoices and billing details:** https://console.apify.com/actors/insights/payouts

Your own test runs do not show as revenue; `eventUsage` is omitted for runs started by the Actor owner.

## Pricing

Pay-per-event. Current prices: 3D asset $0.005/record, token $0.01/token, SVG $0.003/icon, hazard $0.01/record, startup name $0.02/candidate. See each Actor page for current pricing.
