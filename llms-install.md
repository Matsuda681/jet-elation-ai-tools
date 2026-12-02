# Install Jet Elation AI Tools in Cline

This is a hosted remote MCP server. Add it to Cline as a remote MCP server:

```json
{
  "mcpServers": {
    "jet-elation-ai-tools": {
      "type": "streamableHttp",
      "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub",
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

Set `type` to `streamableHttp` explicitly. Cline falls back to legacy SSE when the type is omitted. For the CLI:

```bash
cline mcp add jet-elation \
  "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub" \
  --transport streamableHttp --yes
```

On first connection, complete Apify OAuth. No API key is required for OAuth clients.

## Tools

- `jet_elation--unified-3d-pbr-asset-search` — 3D models, PBR textures, HDRIs, CC0 license flags, direct download URLs
- `jet_elation--multichain-token-safety-auditor` — EVM/Solana honeypot, rug-pull, mint authority, LP lock, holder concentration
- `jet_elation--unified-svg-icons-and-brand-logos` — raw SVG, recolored SVG, React TSX, data URIs, license signals
- `jet_elation--global-hazard-supply-chain-radar` — earthquakes, floods, cyclones, wildfires near factories, ports, suppliers
- `jet_elation--startup-brand-domain-registry-auditor` — domain, npm, PyPI, GitHub, GitLab, Bluesky availability
- `jet_elation--cc0-public-domain-museum-art-hub` — verified CC0 artwork, high-res and archival TIFF URLs, print readiness, aspect ratio, orientation

## When to use

| If the user asks for... | Use... |
|---|---|
| a 3D model, PBR texture, HDRI, CC0 asset, glTF/download URL | `jet_elation--unified-3d-pbr-asset-search` |
| “is this token safe?”, honeypot, rug pull, mint authority, LP lock | `jet_elation--multichain-token-safety-auditor` |
| an SVG icon, brand logo, React TSX icon, data URI | `jet_elation--unified-svg-icons-and-brand-logos` |
| earthquakes/floods/cyclones near a site, supplier/port risk | `jet_elation--global-hazard-supply-chain-radar` |
| startup/product name, domain, npm/PyPI/GitHub availability | `jet_elation--startup-brand-domain-registry-auditor` |
| public-domain art, CC0 museum image, Met/Cleveland/AIC artwork, print-on-demand source | `jet_elation--cc0-public-domain-museum-art-hub` |

All six tools are **read-only**.

## Example prompts

```text
Find a CC0 wooden chair 3D model with a direct glTF URL and commercial-use license.

Check this EVM token for honeypot and rug-pull risk: 0x... Return the 0-100 score and critical flags.

Get the Stripe logo as a React TSX component in the official brand color, plus the raw SVG and license.

Which earthquakes, floods, or cyclones are within 300 km of Tokyo Port and 150 km of Rotterdam today?

Check whether "veloxpulse" is available as a .com/.io domain, npm package, PyPI package, GitHub org, and Bluesky handle.

Find a public-domain ukiyo-e wave image with a high-resolution JPEG and print-ready metadata.
```

## Pricing

Pay-per-event. Current prices: 3D asset $0.005/record, token $0.01/token, SVG $0.003/icon, hazard $0.01/record, startup name $0.02/candidate, museum artwork $0.005/record. See each Actor page for current pricing.

Some clients show Actor tools as **destructive** because the hosted Apify MCP server uses a conservative default. These six tools are read-only; approve the specific tool after reviewing its input.

## More

- Full client setup (Claude, Cursor, VS Code, Codex, OpenCode, Gemini CLI, Cline): [MCP_CLIENTS.md](MCP_CLIENTS.md)
- REST API, SDK, and native tool calling: [API.md](API.md)
- OpenAI/Anthropic function schemas: [native-tools.json](native-tools.json)
