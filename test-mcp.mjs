#!/usr/bin/env node
/**
 * Minimal Streamable HTTP MCP smoke test without extra dependencies.
 *
 * Usage:
 *   $env:APIFY_TOKEN = (npx apify-cli auth token).Trim()
 *   node test-mcp.mjs
 *
 * Optional:
 *   $env:MCP_URL = "https://mcp.apify.com?tools=..."
 */
const token = process.env.APIFY_TOKEN;
if (!token) {
  console.error("APIFY_TOKEN is required");
  process.exit(1);
}

const url =
  process.env.MCP_URL ||
  "https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator";

const headers = {
  Authorization: `Bearer ${token}`,
  "Content-Type": "application/json",
  Accept: "application/json, text/event-stream",
};

const parseBody = async (response) => {
  const text = await response.text();
  const contentType = response.headers.get("content-type") || "";
  if (contentType.includes("text/event-stream")) {
    const dataLines = text
      .split(/\r?\n/)
      .filter((line) => line.startsWith("data:"))
      .map((line) => line.slice(5).trim())
      .filter(Boolean);
    if (dataLines.length === 0) return null;
    return JSON.parse(dataLines[dataLines.length - 1]);
  }
  return text ? JSON.parse(text) : null;
};

const post = async (body, sessionId) => {
  const response = await fetch(url, {
    method: "POST",
    headers: sessionId ? { ...headers, "Mcp-Session-Id": sessionId } : headers,
    body: JSON.stringify(body),
  });
  const parsed = await parseBody(response);
  return { response, parsed };
};

const init = await post({
  jsonrpc: "2.0",
  id: 1,
  method: "initialize",
  params: {
    protocolVersion: "2025-11-25",
    capabilities: {},
    clientInfo: { name: "jet-elation-smoke-test", version: "1.0.0" },
  },
});

if (!init.response.ok) {
  console.error(`initialize failed: HTTP ${init.response.status}`);
  console.error(JSON.stringify(init.parsed));
  process.exit(1);
}

const sessionId = init.response.headers.get("mcp-session-id");
console.log(`initialize: HTTP ${init.response.status}, session=${sessionId ? "yes" : "no"}`);
console.log(`server: ${init.parsed?.result?.serverInfo?.name || "unknown"} ${init.parsed?.result?.serverInfo?.version || ""}`.trim());
console.log(`protocol: ${init.parsed?.result?.protocolVersion || "unknown"}`);

if (sessionId) {
  await post(
    { jsonrpc: "2.0", method: "notifications/initialized", params: {} },
    sessionId,
  );
}

const list = await post(
  { jsonrpc: "2.0", id: 2, method: "tools/list", params: {} },
  sessionId,
);

if (!list.response.ok) {
  console.error(`tools/list failed: HTTP ${list.response.status}`);
  console.error(JSON.stringify(list.parsed));
  process.exit(1);
}

const tools = list.parsed?.result?.tools || [];
console.log(`tools: ${tools.length}`);
for (const tool of tools) {
  console.log(`- ${tool.name}`);
  if (process.env.SHOW_DESCRIPTIONS === "1" && tool.name.startsWith("jet_elation--")) {
    console.log(`  ${String(tool.description || "").slice(0, 180)}`);
  }
}

const expected = [
  "jet_elation--unified-3d-pbr-asset-search",
  "jet_elation--multichain-token-safety-auditor",
  "jet_elation--unified-svg-icons-and-brand-logos",
  "jet_elation--wcag-design-system-token-generator",
  "jet_elation--global-hazard-supply-chain-radar",
  "jet_elation--startup-brand-domain-registry-auditor",
  "jet_elation--cc0-public-domain-museum-art-hub",
  "jet_elation--global-business-day-fx-settlement",
  "jet_elation--steam-deck-deals-and-players-hub",
  "jet_elation--multichain-public-rpc-benchmarker",
  "jet_elation--uav-drone-preflight-weather-gps-safety",
];
const missing = expected.filter((name) => !tools.some((tool) => tool.name === name));
if (missing.length) {
  console.error(`missing tools: ${missing.join(", ")}`);
  process.exit(1);
}
console.log("MCP smoke test: OK");
