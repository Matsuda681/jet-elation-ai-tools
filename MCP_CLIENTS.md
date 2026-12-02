# MCP client setup

One remote MCP URL exposes all eleven Jet Elation tools. OAuth is the default: connect once with Apify, and the client stores the token outside your config.

```text
https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator
```

If a client cannot use OAuth, use an Apify API token as a Bearer header. Keep the token in an environment variable; never commit it.

## Client matrix

| Client | Where | Command or config | Auth |
|---|---|---|---|
| **Claude Desktop** | Settings → Connectors | Add custom connector → paste the URL | OAuth |
| **Claude Code** | CLI | `claude mcp add --transport http jet-elation "<URL>"` | OAuth via `/mcp` |
| **Cursor** | `.cursor/mcp.json` | `mcpServers` entry with `url` | OAuth |
| **VS Code** | `.vscode/mcp.json` | `servers` entry with `type: "http"` and `url` | OAuth |
| **Codex CLI** | `~/.codex/config.toml` | `[mcp_servers.jet-elation]` with `url` | OAuth via `codex mcp login` |
| **OpenCode** | CLI or `opencode.json` | `opencode mcp add ... --url ...` | OAuth via `/mcps` |
| **Gemini CLI** | `~/.gemini/settings.json` | `mcpServers` entry with `httpUrl` | OAuth automatic |
| **Cline** | MCP settings JSON | `mcpServers` entry with `type: "streamableHttp"` and `url` | OAuth |

## Claude Desktop

1. Open **Settings → Connectors**.
2. Select **Add → Add custom connector**.
3. Name it `Jet Elation AI Tools`.
4. Paste the MCP URL above.
5. Finish, connect, and approve the Apify OAuth prompt.

Claude Desktop connects to remote MCP servers from Anthropic's cloud. The URL must be publicly reachable; the combined Apify endpoint is.

## Claude Code

```bash
claude mcp add --transport http jet-elation \
  "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"

claude mcp list
```

Inside a session, run `/mcp`, select `jet-elation`, and authenticate. Use `--scope user` to make it available in every project, or `--scope project` to write `.mcp.json`.

## Cursor

Create `.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "jet-elation": {
      "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"
    }
  }
}
```

Reload Cursor, open the MCP settings, and complete the Apify OAuth flow. Cursor Directory also has an **Add to Cursor** page: <https://cursor.directory/plugins/jet-elation-ai-tools>.

## VS Code

Create `.vscode/mcp.json`:

```json
{
  "servers": {
    "jet-elation": {
      "type": "http",
      "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"
    }
  }
}
```

Use `servers`, not `mcpServers`, in VS Code's own format. Open the Command Palette and run **MCP: List Servers**, then start Copilot Chat in Agent mode. VS Code opens the OAuth browser flow on first connect.

## Codex CLI

```bash
codex mcp add jet-elation --url "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"

codex mcp login jet-elation
codex mcp list
```

Or add this to `~/.codex/config.toml` (or `.codex/config.toml` in a trusted project):

```toml
[mcp_servers.jet-elation]
url = "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"
```

OAuth is the default. For a static token instead:

```toml
[mcp_servers.jet-elation]
url = "https://mcp.apify.com?tools=..."
bearer_token_env_var = "APIFY_TOKEN"
```

## OpenCode

```bash
opencode mcp add jet-elation --global --url "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"

opencode mcp list
```

If the server shows `needs authentication`, open OpenCode, run `/mcps`, select `jet-elation`, and sign in. For a project-local config:

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "servers": {
      "jet-elation": {
        "type": "remote",
        "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator"
      }
    }
  }
}
```

## Gemini CLI

```bash
gemini mcp add --transport http jet-elation \
  "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator" \
  --scope user
```

Or add to `~/.gemini/settings.json`:

```json
{
  "mcpServers": {
    "jet-elation": {
      "httpUrl": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator",
      "timeout": 600000
    }
  }
}
```

`httpUrl` is the Streamable HTTP field. `url` is for the legacy SSE transport. Run `/mcp` inside Gemini CLI to check the connection and authenticate.

## Cline

CLI:

```bash
cline mcp add jet-elation \
  "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator" \
  --transport streamableHttp --yes

cline config mcp --json
```

Or edit the MCP settings JSON:

```json
{
  "mcpServers": {
    "jet-elation": {
      "type": "streamableHttp",
      "url": "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator",
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

Set `type` explicitly. Omitting it falls back to the legacy SSE transport. Restart VS Code after saving; a window reload is not always enough.

## Generic remote MCP client

Point the client at the URL above with Streamable HTTP. If it supports OAuth, use OAuth. If it only supports headers, send `Authorization: Bearer $APIFY_TOKEN`.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `401 Unauthorized` | Complete the OAuth flow, or set `APIFY_TOKEN` in the header. |
| No tools appear | Confirm the `tools=` query string is intact and restart the client. |
| Server shows `needs authentication` | Open the client's MCP panel and sign in with Apify. |
| Client uses SSE | Use the Streamable HTTP setting; the Apify endpoint is not legacy SSE. |
| Tools require approval | The hosted Apify MCP server marks Actor tools conservatively. All eleven Actors are read-only; allow the specific tools if your client asks. |
| Cost concerns | Set a per-run cap in the client or call the REST API with `maxTotalChargeUsd`. |

## Related

- [REST API, SDK, and native tool calling](API.md)
- [AI agent guide](AI_AGENTS.md)
- [LLM install guide](llms-install.md)
- [Official MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Matsuda681/jet-elation-ai-tools)
