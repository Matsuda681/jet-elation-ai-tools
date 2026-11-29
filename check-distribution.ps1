[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ErrorActionPreference = 'Stop'

$serverName = 'io.github.Matsuda681/jet-elation-ai-tools'
$registryUrl = "https://registry.modelcontextprotocol.io/v0.1/servers?search=$serverName"
$glamaUrl = 'https://glama.ai/mcp/connectors/io.github.Matsuda681/jet-elation-ai-tools'
$pulseUrl = 'https://www.pulsemcp.com/servers?search=jet-elation-ai-tools'
$mcpSoUrl = 'https://mcp.so/servers?q=jet-elation-ai-tools'
$browserHeaders = @{
    'User-Agent' = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/126 Safari/537.36'
    'Accept'     = 'text/html,application/xhtml+xml'
}

Write-Host 'MCP distribution check' -ForegroundColor Cyan
Write-Host "Server: $serverName"
Write-Host ''

# 1. Official MCP Registry
try {
    $registry = Invoke-RestMethod -Uri $registryUrl -Method Get
    $count = @($registry.servers).Count
    if ($count -gt 0) {
        $entry = $registry.servers[0]
        $status = $entry._meta.'io.modelcontextprotocol.registry/official'.status
        $version = $entry.server.version
        Write-Host "[OK] Official MCP Registry: $count entry, status=$status, version=$version" -ForegroundColor Green
    } else {
        Write-Host '[--] Official MCP Registry: not found' -ForegroundColor Yellow
    }
} catch {
    Write-Host "[!!] Official MCP Registry: $($_.Exception.Message)" -ForegroundColor Red
}

# 2. Glama
try {
    $glama = Invoke-WebRequest -Uri $glamaUrl -UseBasicParsing -Headers $browserHeaders
    if ($glama.Content -match 'Jet Elation') {
        Write-Host '[OK] Glama: listed' -ForegroundColor Green
    } else {
        Write-Host '[--] Glama: page exists but name not found' -ForegroundColor Yellow
    }
} catch {
    Write-Host "[--] Glama: not listed yet ($($_.Exception.Response.StatusCode.value__))" -ForegroundColor Yellow
}

# 3. PulseMCP
try {
    $pulse = Invoke-WebRequest -Uri $pulseUrl -UseBasicParsing -Headers $browserHeaders
    if ($pulse.Content -match 'Matsuda681|Jet Elation') {
        Write-Host '[OK] PulseMCP: listed' -ForegroundColor Green
    } else {
        Write-Host '[--] PulseMCP: not listed yet (submissions are paused)' -ForegroundColor Yellow
    }
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    if ($code -eq 403) {
        Write-Host '[??] PulseMCP: automated check blocked (403); open the URL manually' -ForegroundColor Yellow
    } else {
        Write-Host "[--] PulseMCP: request failed ($($_.Exception.Message))" -ForegroundColor Yellow
    }
}

# 4. mcp.so
try {
    $mcpSo = Invoke-WebRequest -Uri $mcpSoUrl -UseBasicParsing -Headers $browserHeaders
    if ($mcpSo.Content -match 'Matsuda681|Jet Elation') {
        Write-Host '[OK] mcp.so: listed' -ForegroundColor Green
    } else {
        Write-Host '[--] mcp.so: not listed yet (manual submission required)' -ForegroundColor Yellow
    }
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    if ($code -eq 403) {
        Write-Host '[??] mcp.so: automated check blocked (403); open the URL manually' -ForegroundColor Yellow
    } else {
        Write-Host "[--] mcp.so: request failed ($($_.Exception.Message))" -ForegroundColor Yellow
    }
}

Write-Host ''
Write-Host 'Apify Actors' -ForegroundColor Cyan

$actors = @(
    'unified-3d-pbr-asset-search',
    'multichain-token-safety-auditor',
    'unified-svg-icons-and-brand-logos',
    'global-hazard-supply-chain-radar',
    'startup-brand-domain-registry-auditor'
)

foreach ($actor in $actors) {
    try {
        $a = Invoke-RestMethod -Uri "https://api.apify.com/v2/actors/jet_elation~$actor" -Method Get
        Write-Host ("[OK] {0} | {1} | public={2}" -f $actor, $a.data.title, $a.data.isPublic) -ForegroundColor Green
    } catch {
        Write-Host "[!!] $actor | $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ''
Write-Host 'Manual checks:' -ForegroundColor Cyan
Write-Host "  Glama:    $glamaUrl"
Write-Host "  PulseMCP: $pulseUrl"
Write-Host "  mcp.so:   $mcpSoUrl"
Write-Host "  Registry: $registryUrl"
