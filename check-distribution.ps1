[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ErrorActionPreference = 'Stop'

$serverName = 'io.github.Matsuda681/jet-elation-ai-tools'
$registryUrl = "https://registry.modelcontextprotocol.io/v0.1/servers?search=$serverName"
$glamaUrl = 'https://glama.ai/mcp/connectors/io.github.Matsuda681/jet-elation-ai-tools'
$pulseUrl = 'https://www.pulsemcp.com/servers?search=jet-elation-ai-tools'
$mcpSoUrl = 'https://mcp.so/servers?q=jet-elation-ai-tools'
$lobeHubUrl = 'https://lobehub.com/mcp/matsuda681-jet-elation-ai-tools'
$cursorDirectoryUrl = 'https://cursor.directory/plugins/jet-elation-ai-tools'
$mcpServersOrgUrl = 'https://mcpservers.org/servers/matsuda681/jet-elation-ai-tools'
$clineIssueUrl = 'https://api.github.com/repos/cline/mcp-marketplace/issues/4302'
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
        $entry = $registry.servers | Where-Object { $_._meta.'io.modelcontextprotocol.registry/official'.isLatest -eq $true } | Select-Object -First 1
        if (-not $entry) { $entry = $registry.servers[-1] }
        $status = $entry._meta.'io.modelcontextprotocol.registry/official'.status
        $version = $entry.server.version
        Write-Host "[OK] Official MCP Registry: $count versions, latest=$version, status=$status" -ForegroundColor Green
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
        $health = if ($glama.Content -match 'Unhealthy') { 'Unhealthy' } elseif ($glama.Content -match 'Healthy') { 'Healthy' } else { 'unknown' }
        Write-Host "[OK] Glama: listed, health=$health" -ForegroundColor Green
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

# 5. LobeHub
try {
    $lobe = Invoke-WebRequest -Uri $lobeHubUrl -UseBasicParsing -Headers $browserHeaders
    if ($lobe.StatusCode -eq 200 -and $lobe.Content -match 'Jet Elation') {
        Write-Host '[OK] LobeHub: published page is live' -ForegroundColor Green
    } else {
        Write-Host '[--] LobeHub: page exists but listing not found' -ForegroundColor Yellow
    }
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    if ($code -eq 402 -or $code -eq 403) {
        Write-Host "[??] LobeHub: automated check blocked ($code); open the URL manually" -ForegroundColor Yellow
    } else {
        Write-Host "[--] LobeHub: request failed ($($_.Exception.Message))" -ForegroundColor Yellow
    }
}

# 6. Cursor Directory
try {
    $cursor = Invoke-WebRequest -Uri $cursorDirectoryUrl -UseBasicParsing -Headers $browserHeaders
    if ($cursor.StatusCode -eq 200 -and $cursor.Content -match 'Jet Elation|jet-elation') {
        Write-Host '[OK] Cursor Directory: listed' -ForegroundColor Green
    } else {
        Write-Host '[??] Cursor Directory: page returned an unexpected response' -ForegroundColor Yellow
    }
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    if ($code -eq 429) {
        Write-Host '[??] Cursor Directory: automated check blocked (429); open the URL manually' -ForegroundColor Yellow
    } else {
        Write-Host "[--] Cursor Directory: request failed ($($_.Exception.Message))" -ForegroundColor Yellow
    }
}

# 7. mcpservers.org
try {
    $mcpServers = Invoke-WebRequest -Uri $mcpServersOrgUrl -UseBasicParsing -Headers $browserHeaders
    if ($mcpServers.StatusCode -eq 200 -and $mcpServers.Content -match 'Jet Elation') {
        Write-Host '[OK] mcpservers.org: listed' -ForegroundColor Green
    } else {
        Write-Host '[--] mcpservers.org: page exists but listing not found' -ForegroundColor Yellow
    }
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    if ($code -eq 402 -or $code -eq 403) {
        Write-Host "[??] mcpservers.org: automated check blocked ($code); open the URL manually" -ForegroundColor Yellow
    } else {
        Write-Host "[--] mcpservers.org: request failed ($($_.Exception.Message))" -ForegroundColor Yellow
    }
}

# 8. Cline submission
try {
    $cline = Invoke-RestMethod -Uri $clineIssueUrl -Headers @{ 'User-Agent' = 'opencode-audit'; 'Accept' = 'application/vnd.github+json' }
    Write-Host "[OK] Cline submission: #$($cline.number) state=$($cline.state)" -ForegroundColor Green
} catch {
    Write-Host "[--] Cline submission: $($_.Exception.Message)" -ForegroundColor Yellow
}

Write-Host ''
Write-Host 'Apify Actors' -ForegroundColor Cyan

$actors = @(
    'unified-3d-pbr-asset-search',
    'multichain-token-safety-auditor',
    'unified-svg-icons-and-brand-logos',
    'wcag-design-system-token-generator',
    'global-hazard-supply-chain-radar',
    'startup-brand-domain-registry-auditor',
    'cc0-public-domain-museum-art-hub',
    'global-business-day-fx-settlement',
    'steam-deck-deals-and-players-hub',
    'multichain-public-rpc-benchmarker',
    'uav-drone-preflight-weather-gps-safety'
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
Write-Host "  Glama:            $glamaUrl"
Write-Host "  PulseMCP:         $pulseUrl"
Write-Host "  mcp.so:           $mcpSoUrl"
Write-Host "  Registry:         $registryUrl"
Write-Host "  LobeHub:          $lobeHubUrl"
Write-Host "  Cursor Directory: $cursorDirectoryUrl"
Write-Host "  mcpservers.org:   $mcpServersOrgUrl"
Write-Host "  Cline:            https://github.com/cline/mcp-marketplace/issues/4302"
