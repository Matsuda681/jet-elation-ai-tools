# Top 4 readiness: MCP, REST/API, coding agents, and MCP directories

Updated: 2026-12-02

Scope: the four highest-priority channels for the eleven public Jet Elation Actors.

1. MCP (hosted Apify MCP + client compatibility)
2. REST API / SDK / native function calling
3. Coding agents and AI IDEs
4. MCP directories and registries

---

## 1. MCP

### Verified

- Hosted Streamable HTTP endpoint completed `initialize` and `tools/list` with a real Apify token.
- Server reported `apify-mcp-server 0.23.0`, protocol `2025-11-25`, **15 tools**:
  - 11 Jet Elation Actor tools
  - `get-actor-run`
  - `get-dataset-items`
  - `get-key-value-store-record`
  - `abort-actor-run`
- Smoke test: `node test-mcp.mjs`
- Official Registry: `io.github.Matsuda681/jet-elation-ai-tools@1.4.0`, active, with the 400x400 PNG icon.
- LobeHub: `matsuda681-jet-elation-ai-tools@0.29.0`, status **published**, public page HTTP 200.

### Files

- `test-mcp.mjs` — dependency-free Streamable HTTP smoke test.
- `server.json` — Official Registry manifest, v1.4.0.
- `..\mcp\update-lobehub-manifest.mjs` — maintainer script that refreshes the eleven tool descriptions, sets read-only annotations, and bumps the LobeHub version.
- LobeHub manifest in the public repo: `lhm.plugin.json`.

### Caveat

The hosted Apify MCP server exposes Actor tools with a conservative `destructiveHint`. The eleven Actors are read-only. This is documented in the READMEs and in `AI_AGENTS.md`. A custom MCP server would be required to override the annotation itself.

The owner-auth smoke test lists all 15 tools, including `jet_elation--wcag-design-system-token-generator`. The WCAG Actor is deployed but still private while Apify's 5-per-day publication quota is exhausted; public Store and MCP access will appear after the `isPublic` flip.

---

## 2. REST API / SDK / native function calling

### Added

- `API.md` in the public repo:
  - raw REST `run-sync-get-dataset-items`
  - async runs with `maxTotalChargeUsd`
  - JavaScript `apify-client`
  - Python `apify-client` with `max_total_charge_usd`
  - OpenAI and Anthropic native tool calls
  - a small native-tool dispatcher
  - error/retry guidance
- `native-tools.json`:
  - 11 OpenAI function schemas
  - 11 Anthropic tool schemas
  - Actor ID, MCP tool name, OpenAPI URL, Store URL, and `.md` URL for each
- OpenAPI specs confirmed HTTP 200:
  - `https://api.apify.com/v2/acts/jet_elation~<actor>/builds/default/openapi.json`
- All eleven Actor READMEs now link to MCP client setup and REST/API examples.

### Verification

```bash
node mcp\build-native-tools.mjs --workspace . --out .\public-repo\native-tools.json
```

The generated file contains `openai`, `anthropic`, and `mcp` arrays.

---

## 3. Coding agents and AI IDEs

### Added

`MCP_CLIENTS.md` with copy-paste setup for:

- Claude Desktop
- Claude Code
- Cursor
- VS Code
- Codex CLI
- OpenCode
- Gemini CLI
- Cline

### Verified syntax

- Codex: `[mcp_servers.jet-elation] url = ...`; OAuth via `codex mcp login jet-elation`.
- OpenCode V2: `mcp.servers`, `type: "remote"`; OAuth via `/mcps`.
- Gemini CLI: `mcpServers` with `httpUrl`; OAuth automatic.
- Cline: `type: "streamableHttp"`; OAuth on first connect.
- VS Code: `servers` with `type: "http"`; not `mcpServers`.
- Cursor: `mcpServers` with `url`.
- Claude Code: `claude mcp add --transport http`.

### Cline CLI test

```bash
cline mcp add jet-elation "<combined URL>" --transport streamableHttp --yes
cline config mcp --json
```

Result: `status: installed`, no warnings. The test used `CLINE_MCP_SETTINGS_PATH` in the temp directory, so the user's real Cline config was not modified.

---

## 4. MCP directories and registries

| Destination | Status | Evidence / next action |
|---|---|---|
| **Official MCP Registry** | active `1.4.0` | Includes icon. Republish after changing `server.json`. |
| **LobeHub** | published `0.29.0` | Public page HTTP 200. Bump version and run `plugin update` for future changes. |
| **mcpservers.org** | live | `https://mcpservers.org/servers/matsuda681/jet-elation-ai-tools` |
| **Cursor Directory** | live | `https://cursor.directory/plugins/jet-elation-ai-tools` |
| **mcp.directory** | already submitted | Duplicate submission shows "This repository has already been submitted. We'll review it soon!" |
| **Cline** | issue submitted | `https://github.com/cline/mcp-marketplace/issues/4302` |
| **Glama** | live, ownership verified, **Healthy** | OAuth 2.0 test profile passed; uptime is recovering (4.5% over the last 24h at first check). |
| **PulseMCP** | paused | Registry pickup may happen later. |
| **mcp.so** | paid only | $39; account deletion requested. |
| **MCP Market** | paid only | $29; skipped. |
| **Smithery** | closed | MCP proxy shut down 2026-10-31. |
| **Awesome Remote MCP Servers** | PR #6420 open | CI passed; no maintainer review yet. |

### mcp.directory

The form accepted the repo on 2026-11-29. A second submission on 2026-12-01 returned the duplicate message, which confirms the repository is queued. Do not resubmit again.

### Glama

Ownership is verified. The test profile uses **OAuth 2.0**, so Glama authenticates without a static API token.

- Test Connection: **success — 378 ms — Healthy**
- Public connector page: **Healthy**, uptime 4.5% over the last 24 hours at first check; it will rise as new checks pass.
- No full account token was pasted into Glama.

---

## Builds shipped

| Actor | Build |
|---|---|
| `unified-3d-pbr-asset-search` | 1.0.9 |
| `multichain-token-safety-auditor` | 1.0.7 |
| `unified-svg-icons-and-brand-logos` | 1.0.6 |
| `global-hazard-supply-chain-radar` | 1.0.7 |
| `startup-brand-domain-registry-auditor` | 1.0.10 |
| `cc0-public-domain-museum-art-hub` | 1.0.5 |
| `global-business-day-fx-settlement` | current |
| `steam-deck-deals-and-players-hub` | current |
| `multichain-public-rpc-benchmarker` | 1.0.1 |
| `uav-drone-preflight-weather-gps-safety` | current |
| `wcag-design-system-token-generator` | 1.0.5 |

Public repo: latest `main`.

## Remaining blockers

- Glama is Healthy; monitor uptime as the 24-hour window rolls over.
- mcp.directory and Cline are pending review.
- Awesome Remote MCP Servers PR is waiting for a maintainer.
- LobeHub and the Official Registry need a version bump after future metadata changes.

## Repeatable checks

Run from the `Apify` workspace root.

```powershell
# MCP endpoint
$env:APIFY_TOKEN = (npx apify-cli auth token).Trim()
node .\public-repo\test-mcp.mjs

# Official Registry manifest
Push-Location .\public-repo
& "$env:TEMP\mcp-publisher.exe" validate
& "$env:TEMP\mcp-publisher.exe" publish
Pop-Location

# LobeHub
npx @lobehub/market-cli plugin list --output json
npx @lobehub/market-cli plugin update --dir .\public-repo

# Native tool schemas
node mcp\build-native-tools.mjs --workspace . --out .\public-repo\native-tools.json
```
