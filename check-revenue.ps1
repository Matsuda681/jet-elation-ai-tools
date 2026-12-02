param(
    [string]$Token = $env:APIFY_TOKEN
)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

if (-not $Token) {
    try {
        $Token = (npx --yes apify-cli@latest auth token).Trim()
    } catch {
        Write-Host 'APIFY_TOKEN is not set and apify-cli is not available.' -ForegroundColor Red
        Write-Host 'Set $env:APIFY_TOKEN or install Node/apify-cli first.'
        exit 1
    }
}

$actorNames = [ordered]@{
    'fVVXdQQGrxoYwGDpr' = '3D Asset Search'
    'p57SdpDYlNRPZRUCd' = 'Token Safety Checker'
    'sy5OdwUO80RPpBrD0' = 'Public RPC Benchmark'
    'WkTl6QuOrsyhg5SAk' = 'SVG Icon Search'
    'ulkew4WlPmODQitIn' = 'Supply Chain Risk Monitor'
    'hIgQkJWFDr2VcNQtF' = 'Startup Name Checker'
    'dGLLrfbW1Fde8EY2B' = 'Public Domain Art Search'
    '6Ur13gjB55mS1vlXY' = 'Business Day & FX Settlement'
    'ZgsHzsENBCEQ9fAP5' = 'Steam Deck Deals'
    '0IooXFKO5dyIFO8TG' = 'Drone Flight Weather'
    'jfKUMmnqTxG1W7vi5' = 'WCAG Design System'
}

$stats = @{}
foreach ($id in $actorNames.Keys) {
    $stats[$id] = [pscustomobject]@{
        Actor         = $actorNames[$id]
        Runs          = 0
        ChargedRuns   = 0
        ChargedEvents = 0
        RevenueUsd    = 0.0
    }
}

$originStats = @{}

Write-Host 'Fetching recent Actor runs...' -ForegroundColor Cyan
$uri = 'https://api.apify.com/v2/actor-runs?desc=1&limit=1000'
$response = Invoke-RestMethod -Uri $uri -Headers @{ Authorization = "Bearer $Token" }
$runs = @($response.data.items)

foreach ($run in $runs) {
    if (-not $stats.ContainsKey($run.actId)) { continue }

    $s = $stats[$run.actId]
    $s.Runs += 1

    $chargedCount = 0
    if ($run.chargedEventCounts) {
        foreach ($prop in $run.chargedEventCounts.PSObject.Properties) {
            $chargedCount += [int]$prop.Value
        }
    }

    $runRevenue = 0.0
    if ($run.eventUsage) {
        foreach ($prop in $run.eventUsage.PSObject.Properties) {
            if ($prop.Value -and $prop.Value.eventTotalUsd) {
                $runRevenue += [double]$prop.Value.eventTotalUsd
            }
        }
    }

    if ($chargedCount -gt 0) {
        $s.ChargedRuns += 1
        $s.ChargedEvents += $chargedCount
    }
    if ($runRevenue -gt 0) {
        $s.RevenueUsd += $runRevenue
    }

    $origin = if ($run.meta -and $run.meta.origin) { [string]$run.meta.origin } else { 'UNKNOWN' }
    if (-not $originStats.ContainsKey($origin)) {
        $originStats[$origin] = [pscustomobject]@{
            Origin        = $origin
            Runs          = 0
            ChargedRuns   = 0
            ChargedEvents = 0
            RevenueUsd    = 0.0
        }
    }
    $o = $originStats[$origin]
    $o.Runs += 1
    if ($chargedCount -gt 0) {
        $o.ChargedRuns += 1
        $o.ChargedEvents += $chargedCount
    }
    if ($runRevenue -gt 0) {
        $o.RevenueUsd += $runRevenue
    }
}

Write-Host ''
Write-Host 'Revenue by Actor (last 1000 runs)' -ForegroundColor Cyan
$stats.Values |
    Select-Object Actor,
        Runs,
        ChargedRuns,
        ChargedEvents,
        @{ Name = 'RevenueUsd'; Expression = { [math]::Round($_.RevenueUsd, 4) } } |
    Format-Table -AutoSize

$totalRevenue = ($stats.Values | Measure-Object -Property RevenueUsd -Sum).Sum
$totalCharged = ($stats.Values | Measure-Object -Property ChargedEvents -Sum).Sum
Write-Host ("Total charged events: {0}" -f $totalCharged)
Write-Host ("Total revenue in these runs: `${0:N4}" -f $totalRevenue) -ForegroundColor Green

Write-Host ''
Write-Host 'Revenue by run origin' -ForegroundColor Cyan
$originStats.Values |
    Sort-Object RevenueUsd -Descending |
    Select-Object Origin,
        Runs,
        ChargedRuns,
        ChargedEvents,
        @{ Name = 'RevenueUsd'; Expression = { [math]::Round($_.RevenueUsd, 4) } } |
    Format-Table -AutoSize

Write-Host ''
Write-Host 'Where to see the authoritative numbers' -ForegroundColor Cyan
Write-Host '  Analytics (revenue, costs, profit, users):'
Write-Host '    https://console.apify.com/actors/insights/analytics'
Write-Host '  Payouts (invoices, billing details, identity verification):'
Write-Host '    https://console.apify.com/actors/insights/payouts'
Write-Host '  Per-run detail:'
Write-Host '    https://console.apify.com/view/runs/<run-id>'

Write-Host ''
Write-Host 'Notes' -ForegroundColor Cyan
Write-Host '  - MCP = runs started through the Apify MCP server (Claude, Cursor, etc.).'
Write-Host '  - APIFY_AI = runs started through Apify AI.'
Write-Host '  - API includes agents using the REST/JS/Python API; not every API run is an AI agent.'
Write-Host '  - eventUsage is omitted for runs started by the Actor owner, so your own tests do not show as revenue.'
Write-Host '  - Only paid-plan external users count toward profit.'
Write-Host '  - Profit = 0.8 * revenue - platform costs.'
Write-Host '  - Payout invoices are generated on the 11th of each month.'
