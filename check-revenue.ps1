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
    'dGLLrfbW1Fde8EY2B' = 'Public Domain Art Search'
    'WkTl6QuOrsyhg5SAk' = 'SVG Icon Search'
    'ulkew4WlPmODQitIn' = 'Supply Chain Risk Monitor'
    'hIgQkJWFDr2VcNQtF' = 'Startup Name Checker'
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
Write-Host 'Where to see the authoritative numbers' -ForegroundColor Cyan
Write-Host '  Analytics (revenue, costs, profit, users):'
Write-Host '    https://console.apify.com/actors/insights/analytics'
Write-Host '  Payouts (invoices, billing details, identity verification):'
Write-Host '    https://console.apify.com/actors/insights/payouts'
Write-Host '  Per-run detail:'
Write-Host '    https://console.apify.com/view/runs/<run-id>'

Write-Host ''
Write-Host 'Notes' -ForegroundColor Cyan
Write-Host '  - eventUsage is omitted for runs started by the Actor owner, so your own tests do not show as revenue.'
Write-Host '  - Only paid-plan external users count toward profit.'
Write-Host '  - Profit = 0.8 * revenue - platform costs.'
Write-Host '  - Payout invoices are generated on the 11th of each month.'
