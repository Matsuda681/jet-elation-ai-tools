# MCP Directory Submission Kit

Prepared copy and steps for listing **Jet Elation AI Tools** in MCP directories and the Official MCP Registry.

The combined server exposes eleven public Apify Actors:

- `jet_elation--unified-3d-pbr-asset-search`
- `jet_elation--multichain-token-safety-auditor`
- `jet_elation--multichain-public-rpc-benchmarker`
- `jet_elation--unified-svg-icons-and-brand-logos`
- `jet_elation--wcag-design-system-token-generator`
- `jet_elation--global-hazard-supply-chain-radar`
- `jet_elation--startup-brand-domain-registry-auditor`
- `jet_elation--cc0-public-domain-museum-art-hub`
- `jet_elation--global-business-day-fx-settlement`
- `jet_elation--steam-deck-deals-and-players-hub`
- `jet_elation--uav-drone-preflight-weather-gps-safety`

All eleven Actors are public and included in the combined MCP URL.

---

## Where to check pickup

Last checked: 2026-12-02.

| Destination | Where to look | Status |
|---|---|---|
| **Official MCP Registry** | https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Matsuda681/jet-elation-ai-tools | ✅ active, **v1.4.0** with 400×400 icon |
| **Glama** | https://glama.ai/mcp/connectors/io.github.Matsuda681/jet-elation-ai-tools | ✅ live, ownership verified, **Healthy**. OAuth 2.0 test profile passed; uptime recovering (4.5% at first check). |
| **PulseMCP** | https://www.pulsemcp.com/servers?search=jet-elation-ai-tools | ⏳ not listed yet; submissions paused, registry pickup may take time |
| **mcp.so** | https://mcp.so/servers?q=jet-elation-ai-tools | ⏳ not listed; paid-only $39; account deletion requested |
| **Apify MCP** | https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator | ✅ 15 tools with owner auth; WCAG actor is deployed but awaits Apify Store publication (daily quota) |
| **mcpservers.org** | https://mcpservers.org/servers/matsuda681/jet-elation-ai-tools | ✅ **LIVE**; indexed in multiple languages |
| **mcp.directory** | https://mcp.directory/submit | ⏳ already submitted; duplicate message on 2026-12-01 confirms the repo is queued; listing still 404 |
| **MCP Market** | https://mcpmarket.com/ | ⏳ free queue not available on the form; $29 paid option only; skipped |
| **Cursor Directory** | https://cursor.directory/plugins/jet-elation-ai-tools | ✅ LIVE; Add to Cursor available |
| **Cline** | https://github.com/cline/mcp-marketplace/issues/4302 | ⏳ free submission posted 2026-12-01; Cline CLI accepted the server config; pending review |
| **GitHub MCP Registry** | https://github.com/mcp | ⏳ free but curated; not immediate |
| **Awesome Remote MCP Servers** | https://github.com/punkpeye/awesome-remote-mcp-servers/pull/6420 | ⏳ PR #6420 open; CI passed; not merged |
| **LobeHub** | https://lobehub.com/mcp/matsuda681-jet-elation-ai-tools | ✅ **published 0.29.0**; public page HTTP 200 |
| **Smithery** | https://smithery.ai | closed (MCP proxy shut down 2026-10-31) |

The Official MCP Registry is the canonical source. If the entry is active there, aggregators can pull it. Glama already did. PulseMCP and mcp.so may lag or require manual submission.

Run `.\check-distribution.ps1` to check these automatically.

### Traffic / conversion check (2026-11-30)

- **mcpservers.org** and **Cursor Directory** are live and indexed among the new listings.
- Last 1,000 Actor runs: **API 3 / CLI 9 / MCP 0 / APIFY_AI 0**.
- Charged events: **0**. Revenue: **$0.00**.
- Public Actor stats: **1 total user, 0 monthly users, 0 reviews, 0 bookmarks** per Actor.
- LobeHub published `0.25.0`; mcp.directory duplicate submission queued; Cline issue #4302 pending; Cursor Directory live; Awesome Remote PR open; Glama Unhealthy.
- Conclusion: the listings have not yet produced measurable Actor runs or revenue. mcpservers.org is the first live listing.

### Traffic / conversion check (2026-12-01)

- Last 1,000 Actor runs: **12 total** (API 3 / CLI 9 / MCP 0 / APIFY_AI 0).
- Charged events: **0**. Revenue: **$0.00**.
- No external paying users yet. Top 4 readiness is infrastructure and discovery work; it does not create demand by itself.

### Free submissions executed (2026-11-29)

- **mcpservers.org** — free submission sent. Category: Development. Remote URL and OAuth scheme included. Confirmation: “送信完了”. Review within 2 weeks.
- **mcp.directory** — free submission sent for `https://github.com/Matsuda681/jet-elation-ai-tools`. Confirmation: “Server Submitted!”. Review within 24 hours.
- **MCP Market** — skipped. The form only offers the $29 paid listing; no free queue is exposed.
- **Cursor Directory** — LIVE at https://cursor.directory/plugins/jet-elation-ai-tools with an "Add to Cursor" install button.
- **Awesome Remote MCP Servers** — PR #6420 opened with the Glama connector badge. The `check-submission` CI passed. Pending maintainer review.
- **LobeHub** — published as `matsuda681-jet-elation-ai-tools@0.25.0`. Status is **published**; public page returns HTTP 200.
- **Cline** — issue #4302 submitted on 2026-12-01. The 400×400 logo was already present and the Cline CLI accepted the server config.
- **GitHub MCP Registry** — not submitted. Curated onboarding; not immediate.

### Top 4 readiness updates (2026-12-01)

- **MCP:** Hosted endpoint passed `initialize` + `tools/list` (9 tools). Official Registry republished as `1.0.1` with the 400×400 icon.
- **REST/API:** Added `API.md` (REST, JS/Python `apify-client`, OpenAI/Anthropic native calls, cost caps) and `native-tools.json` (5 OpenAI + 5 Anthropic schemas). OpenAPI specs confirmed HTTP 200.
- **Coding agents:** Added `MCP_CLIENTS.md` for Claude Desktop/Code, Cursor, VS Code, Codex CLI, OpenCode, Gemini CLI, and Cline. Cline CLI installed the server config without warnings.
- **Directories:** LobeHub moved to `published 0.25.0`; Cline issue #4302 submitted; mcp.directory duplicate submission confirmed the repo is queued; Glama ownership is verified and its OAuth 2.0 test profile now passes (**Healthy**).

### Museum art launch (2026-12-02)

- **New Actor:** `cc0-public-domain-museum-art-hub` is public, with pay-per-event pricing at **$0.005 per verified artwork**.
- **MCP:** Hosted endpoint passed `initialize` + `tools/list` with **14 tools** (10 Actor tools + 4 run/storage tools).
- **REST/API:** `native-tools.json` regenerated with **10 OpenAI + 10 Anthropic** function schemas; all OpenAPI specs return HTTP 200.
- **Registry:** Official MCP Registry republished as **1.3.0**; `server.json` validates.
- **LobeHub:** updated to **0.28.0** with the RPC benchmark, museum, Steam Deck, and drone tools and `readOnlyHint: true`.
- **Docs:** README, AI_AGENTS, API, MCP_CLIENTS, llms.txt, llms-install, launch kit, and directory copy now describe eleven Actors.
- **Actor build:** `cc0-public-domain-museum-art-hub` build **1.0.5**; live run returned 5/5 CC0 records across the three museums.

### WCAG design-system launch (2026-12-02)

- **New Actor:** `wcag-design-system-token-generator`, build **1.0.2**, deployed with the `design-system-generated` pay-per-event at **$0.02 per valid design system**.
- **Platform verification:** mock run and live run both returned a valid 14/14 normal-text audit plus 14/14 large-text/UI checks; Fontsource was live with 2,103 catalog fonts.
- **MCP:** added to the combined URL and the LobeHub manifest; native tool name `generate_design_system`.
- **Publication:** Apify's account-wide daily publication quota (5 changes/day) blocked the final `isPublic` flip on the first attempt. The build, SEO title, SEO description, and categories are set; retry publication after the quota resets.
- **Docs:** README, AI_AGENTS, API, MCP_CLIENTS, llms.txt, llms-install, launch kit, and directory copy now describe eleven Actors.

See `TOP4_READINESS.md` for evidence and repeatable checks.

---

## Listing copy

**Name**

```text
Jet Elation AI Tools
```

**Tagline**

```text
Eleven Apify Actors for 3D assets, token safety, EVM RPC benchmarks, SVG icons, WCAG design-system tokens, supply-chain risk, startup names, CC0 museum art, business-day/FX settlement, Steam Deck deals, and drone flight weather.
```

**Short description (under 100 characters)**

```text
Apify tools for 3D, tokens, RPCs, SVG, WCAG tokens, hazards, names, art, FX, drone weather.
```

**Long description**

```text
Jet Elation AI Tools is a curated MCP server that exposes eleven Apify Actors as agent tools:
3D asset search across Poly Haven, ambientCG, and Sketchfab; token safety checks for EVM and
Solana; public EVM RPC benchmarking with ChainID, block lag, gas price, and archive checks;
SVG icon and brand-logo generation; WCAG color palettes, Tailwind design tokens, and accessible
text pairing; natural-hazard proximity alerts for supply chains; startup name availability across
domains, npm, PyPI, GitHub, and more; verified CC0 artwork
from The Met, Cleveland Museum of Art, and the Art Institute of Chicago with print-ready image
URLs; joint business days and T+N settlement dates with UTC overlap and ECB FX rates; Steam Deck
game deals with ProtonDB compatibility; and hourly drone flight weather/GPS safety with NOAA Kp
space weather. Connect once with Apify OAuth and call any tool with plain JSON. All eleven Actors
use limited permissions.
```

**MCP server URL**

```text
https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator
```

**Authentication**

```text
OAuth via Apify on first connection. Bearer token supported for clients without OAuth.
```

**Categories**

```text
AI & Machine Learning, Search, Developer Tools, Data, Web Scraping, Crypto, Supply Chain
```

**Tool list**

```text
- jet_elation--unified-3d-pbr-asset-search: 3D models, PBR textures, HDRIs, CC0 license flags, direct download URLs
- jet_elation--multichain-token-safety-auditor: EVM/Solana honeypot, rug-pull, mint authority, LP lock, holder concentration
- jet_elation--multichain-public-rpc-benchmarker: latency, ChainID integrity, block lag, gas price, archive support, and health of public EVM RPC endpoints
- jet_elation--unified-svg-icons-and-brand-logos: raw SVG, recolored SVG, React TSX, data URIs, license signals
- jet_elation--global-hazard-supply-chain-radar: earthquakes, floods, cyclones, wildfires near factories, ports, suppliers
- jet_elation--startup-brand-domain-registry-auditor: domain, npm, PyPI, GitHub, GitLab, Bluesky availability
- jet_elation--cc0-public-domain-museum-art-hub: verified CC0 artwork, high-res and archival TIFF URLs, print readiness, aspect ratio, orientation
- jet_elation--global-business-day-fx-settlement: joint business days, T+N settlement date, UTC business-hour overlap, ECB FX rates and converted amounts
- jet_elation--steam-deck-deals-and-players-hub: cheap PC game deals, live Steam players, ProtonDB Steam Deck tier, Deck Value Score
- jet_elation--uav-drone-preflight-weather-gps-safety: hourly GO/CAUTION/NO_GO drone flight safety from Open-Meteo winds, rain, visibility, daylight, and NOAA Kp space weather
```

**Example prompts**

```text
Find a CC0 wooden chair 3D model with a direct glTF URL and commercial-use license.

Check this EVM token for honeypot and rug-pull risk: 0x... Return the 0-100 score and critical flags.

Find the fastest synced public RPC for Ethereum, Base, and Arbitrum. Show latency, ChainID, block lag, archive support, and gas price, ranked per chain.

Get the Stripe logo as a React TSX component in the official brand color, plus the raw SVG and license.

Which earthquakes, floods, or cyclones are within 300 km of Tokyo Port and 150 km of Rotterdam today?

Check whether "veloxpulse" is available as a .com/.io domain, npm package, PyPI package, GitHub org, and Bluesky handle.

Find a public-domain ukiyo-e wave image with a high-resolution JPEG and print-ready metadata.

Calculate T+2 for a USD 1,000 payment that must settle when JP, US, and GB are all open. Show blocking holidays, the UTC overlap, and the ECB conversion to JPY, EUR, and GBP.

Find the best Steam Deck deals under $15 with at least a Gold ProtonDB rating.

Is it safe to fly a drone at Tokyo Bay tomorrow at 80 m, considering wind, gusts, visibility, and the Kp index?
```

**Pricing**

```text
Pay-per-event. Current prices: 3D asset $0.005/record, token $0.01/token, public RPC $0.003/RPC,
SVG $0.003/icon, hazard $0.01/record, startup name $0.02/candidate, museum artwork $0.005/record,
business-day/FX row $0.005/record, Steam Deck deal $0.01/game, drone flight slot $0.003/slot.
See each Actor page for current pricing.
```

**Links**

```text
Website: https://apify.com/jet_elation
3D: https://apify.com/jet_elation/unified-3d-pbr-asset-search.md
Token: https://apify.com/jet_elation/multichain-token-safety-auditor.md
SVG: https://apify.com/jet_elation/unified-svg-icons-and-brand-logos.md
Hazard: https://apify.com/jet_elation/global-hazard-supply-chain-radar.md
Startup: https://apify.com/jet_elation/startup-brand-domain-registry-auditor.md
Museum art: https://apify.com/jet_elation/cc0-public-domain-museum-art-hub.md
Business days / FX: https://apify.com/jet_elation/global-business-day-fx-settlement.md
Steam Deck: https://apify.com/jet_elation/steam-deck-deals-and-players-hub.md
EVM RPC: https://apify.com/jet_elation/multichain-public-rpc-benchmarker.md
Drone weather: https://apify.com/jet_elation/uav-drone-preflight-weather-gps-safety.md
```

---

## 1. Official MCP Registry (primary)

**Status: ✅ Published** as `io.github.Matsuda681/jet-elation-ai-tools` version 1.0.0.

The Official MCP Registry is the best first step. PulseMCP and other aggregators pick it up automatically.

1. Create a public GitHub repository, for example `jet-elation-ai-tools`.
2. `server.json` already uses `Matsuda681`. Update the `name` and `repository` fields if the repo owner changes.
3. Keep `server.json` at the repository root.
4. Install `mcp-publisher` and publish.

Windows install:

```powershell
$arch = if ([System.Runtime.InteropServices.RuntimeInformation]::ProcessArchitecture -eq "Arm64") { "arm64" } else { "amd64" }
Invoke-WebRequest -Uri "https://github.com/modelcontextprotocol/registry/releases/latest/download/mcp-publisher_windows_$arch.tar.gz" -OutFile "mcp-publisher.tar.gz"
tar xf mcp-publisher.tar.gz mcp-publisher.exe
Remove-Item mcp-publisher.tar.gz
```

Publish:

```powershell
.\mcp-publisher.exe login github
.\mcp-publisher.exe validate
.\mcp-publisher.exe publish
```

Verify:

```powershell
Invoke-RestMethod "https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Matsuda681/jet-elation-ai-tools"
```

Requirements:

- The `name` in `server.json` must start with `io.github.Matsuda681/`.
- The GitHub repository URL must exist and match the namespace.
- The remote URL must be public. The Apify MCP endpoint is public, but running Actors requires OAuth.
- The Official Registry is in preview; breaking changes or data resets may occur.

Docs: https://github.com/modelcontextprotocol/registry/tree/main/docs

---

## 2. mcp.so

**Status: paid-only, skipped.** As of 2026-11-29, both the Remote Server and MCP Server forms only offer a $39 one-time paid listing. No free-review option is displayed.

- Do not list unless you choose to pay $39.
- The GitHub OAuth account created during evaluation is being deleted. An account-deletion request was submitted through mcp.so Support Tickets on 2026-11-29.
- The mcp.so GitHub OAuth authorization has been revoked.
- If you later choose to pay: https://mcp.so/submit?type=remote-server, use the combined MCP URL and the listing copy above.

---

## 3. Glama

Glama is free and imports the Official MCP Registry hourly.

- Directory: https://glama.ai/mcp/servers
- Auto-imported connector: https://glama.ai/mcp/connectors/io.github.Matsuda681/jet-elation-ai-tools
- Server listing: https://glama.ai/mcp/servers/Matsuda681/jet-elation-ai-tools
- The Glama account used during evaluation has been deleted. The auto-imported connector remains because it is derived from the Official Registry.
- Ownership was verified on 2026-12-01 via the linked GitHub identity.
- The test profile uses **OAuth 2.0**, so no static full-account token was shared with Glama.
- **Test Connection succeeded** (378 ms, Healthy). The public connector page now reports **Healthy**; uptime was 4.5% over the prior 24 hours at first check and will rise as new checks pass.
- If OAuth ever fails, fall back to a dedicated, least-privilege Apify token created only for Glama.
- If the listing does not appear, use **Add Server → Hosted endpoint** with the combined MCP URL. The "Runs from source" tab requires the server implementation in the GitHub repo, so use "Hosted endpoint".

---

## 4. Awesome MCP Servers

Open a pull request against:

https://github.com/punkpeye/awesome-mcp-servers

Add one line under the most relevant section (Remote or Search):

```markdown
- [Jet Elation AI Tools](https://github.com/Matsuda681/jet-elation-ai-tools) - Eleven Apify Actors for 3D assets, token safety, EVM RPC benchmarks, SVG icons, supply-chain risk, startup names, CC0 art, FX settlement, Steam Deck deals, and drone flight weather.
```

Follow the repository's contribution rules. Some awesome lists require an open-source server implementation; the GitHub repository should contain the docs and `server.json` even if execution is hosted by Apify.

---

## 5. PulseMCP

Submissions are temporarily paused. Do not submit manually. Publish to the Official MCP Registry; PulseMCP states that it will pick up registry entries automatically when submissions reopen.

Status: https://www.pulsemcp.com/submit

---

## 6. Smithery

Smithery's MCP proxy and managed identity shut down on 2026-10-31. Do not spend time on a Smithery listing. Use the Official MCP Registry and mcp.so/Glama instead.

Status: https://smithery.ai

---

## 7. Apify MCP server (already live)

The Apify MCP server exposes the Actors through `search-actors` and `fetch-actor-details`. No directory submission is needed. Improve discovery by:

- Keeping the Actor titles and SEO descriptions aligned with the search terms.
- Getting external runs, reviews, and bookmarks (quality score).
- Adding agent-oriented example prompts to each Actor README.
- Checking the Actor pages with `.md` after each push.

Search terms to test:

```text
polyhaven, ambientcg, sketchfab, 3d model, hdri, pbr texture
token safety, honeypot, rug pull, solana token
svg icon, brand logo, iconify, simple icons
supply chain risk, earthquake, flood, natural disaster
startup name, domain availability, brand name checker
public domain art, CC0 art, met museum, cleveland museum, art institute chicago, print on demand
```

---

## Pre-submission checklist

- [x] Published to the Official MCP Registry as `io.github.Matsuda681/jet-elation-ai-tools`.
- [x] Glama auto-imported the connector from the Official Registry; account deleted and OAuth revoked.
- [x] mcp.so skipped because it is paid-only ($39); account deletion requested and OAuth revoked.
- [x] All eleven public Actors are reachable through the combined MCP URL.
- [ ] OAuth connection works in at least one client (Claude Desktop, Cursor, or VS Code).
- [ ] Each Actor page has the new title and SEO description.
- [ ] Each Actor has a logo and a sample output in the Publishing tab.
- [x] The museum Actor is public and included in the combined MCP URL.
- [ ] The GitHub repository exists and contains `README.md`, `AI_AGENTS.md`, `server.json`, and `jet-elation-ai-tools.json`.
- [ ] `server.json` has the correct GitHub username and namespace.
- [ ] Pricing is current and stated in the listing.
- [ ] The listing copy has no broken links.
