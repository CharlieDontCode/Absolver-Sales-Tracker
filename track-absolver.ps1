<#
.SYNOPSIS
  Checks Absolver's current Steam price (US storefront) and updates the local sale tracker.

.DESCRIPTION
  Queries Steam's public appdetails endpoint for Absolver (app 473690), compares the
  result with the previous check, and writes two files next to this script:

    tracker-status.js   live data read by index.html (window.ABSOVER_TRACKER)
    tracker-state.json  full tracker state: last result, recent checks and change log

  State includes saleEnd for the known Steam Winter Sale 2026 promotion
  (2027-01-04T18:00:00Z: Steam lists "Offer ends January 4"; the 18:00 UTC
  close follows Valve's Winter Sale schedule at 10:00 Pacific).

  No API key, no third-party service and no administrator rights are needed.

.PARAMETER Install
  Registers a daily Windows scheduled task ("AbsolverSaleTracker") for the current user.

.PARAMETER Uninstall
  Removes the "AbsolverSaleTracker" scheduled task.

.PARAMETER At
  Time of day for the daily check when used with -Install, 24-hour HH:mm (default 09:00).

.PARAMETER Quiet
  Suppresses console output (used by the scheduled task).

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\track-absolver.ps1

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\track-absolver.ps1 -Install

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\track-absolver.ps1 -Install -At 18:30

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\track-absolver.ps1 -Uninstall
#>
[CmdletBinding()]
param(
  [switch]$Install,
  [switch]$Uninstall,
  [string]$At = '09:00',
  [switch]$Quiet
)

$ErrorActionPreference = 'Stop'

$AppId       = '473690'
$ApiUrl      = 'https://store.steampowered.com/api/appdetails?appids=' + $AppId + '&cc=us&l=english'
$TaskName    = 'AbsolverSaleTracker'
# Steam's US store page lists the current promotion as ending January 4, 2027.
# The 10:00 Pacific close (18:00 UTC) follows Valve's Steam Winter Sale schedule.
$KnownSaleEnds = @{
  '2026-12-17T19:54:13Z' = '2027-01-04T18:00:00Z'
}
$ScriptPath  = $PSCommandPath
$ScriptDir   = $PSScriptRoot
$StatePath   = Join-Path $ScriptDir 'tracker-state.json'
$StatusPath  = Join-Path $ScriptDir 'tracker-status.js'
$Utf8NoBom   = New-Object System.Text.UTF8Encoding($false)
$Invariant   = [System.Globalization.CultureInfo]::InvariantCulture

function Test-AtTime {
  param([string]$Value)
  $parsed = [datetime]::MinValue
  $ok = [datetime]::TryParseExact(
    $Value,
    'HH:mm',
    $Invariant,
    [System.Globalization.DateTimeStyles]::None,
    [ref]$parsed
  )
  if (-not $ok) {
    throw "Invalid -At value '$Value'. Use 24-hour HH:mm, for example 09:00 or 18:30."
  }
  return $parsed
}

function Format-Money {
  param([int]$Cents, [string]$Currency)
  $amount = ([double]$Cents / 100.0).ToString('0.00', $Invariant)
  if ($Currency -eq 'USD') { return '$' + $amount }
  return $Currency + ' ' + $amount
}

function ConvertTo-IsoUtcString {
  param($Value)
  if ($null -eq $Value) { return $null }
  if ($Value -is [datetime]) {
    return $Value.ToUniversalTime().ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", $Invariant)
  }
  $text = [string]$Value
  if (-not $text) { return $null }
  $parsed = [datetime]::MinValue
  $styles = [System.Globalization.DateTimeStyles]::AssumeUniversal -bor [System.Globalization.DateTimeStyles]::AdjustToUniversal
  if ([datetime]::TryParse($text, $Invariant, $styles, [ref]$parsed)) {
    return $parsed.ToUniversalTime().ToString("yyyy-MM-dd'T'HH:mm:ss'Z'", $Invariant)
  }
  return $text
}

function Get-TaskModuleAvailable {
  return [bool](Get-Command -Name 'Register-ScheduledTask' -ErrorAction SilentlyContinue)
}

function Install-TrackerTask {
  param([string]$TimeText)
  $atTime = Test-AtTime $TimeText
  $arguments = '-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "' + $ScriptPath + '" -Quiet'
  $installedWith = ''

  if (Get-TaskModuleAvailable) {
    try {
      $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument $arguments
      $trigger = New-ScheduledTaskTrigger -Daily -At $atTime
      $settings = New-ScheduledTaskSettingsSet `
        -AllowStartIfOnBatteries `
        -DontStopIfGoingOnBatteries `
        -StartWhenAvailable `
        -MultipleInstances IgnoreNew `
        -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
      Register-ScheduledTask `
        -TaskName $TaskName `
        -Action $action `
        -Trigger $trigger `
        -Settings $settings `
        -Description 'Checks the Steam US price for Absolver (app 473690) and updates the local sale tracker.' `
        -Force | Out-Null
      $installedWith = 'ScheduledTasks'
    } catch {
      $installedWith = ''
    }
  }

  if (-not $installedWith) {
    $taskRun = 'powershell.exe ' + $arguments
    & schtasks.exe /Create /TN $TaskName /TR $taskRun /SC DAILY /ST $atTime.ToString('HH:mm', $Invariant) /F | Out-Null
    if ($LASTEXITCODE -ne 0) {
      throw 'Could not register the scheduled task with ScheduledTasks or schtasks.'
    }
    $installedWith = 'schtasks'
  }

  Write-Host ''
  Write-Host '  Daily Absolver price check installed.' -ForegroundColor Green
  Write-Host ('  Task name : ' + $TaskName + '  (' + $installedWith + ')')
  Write-Host ('  Runs      : every day at ' + $atTime.ToString('HH:mm', $Invariant) + ' local time')
  Write-Host ('  Command   : powershell.exe ' + $arguments)
  Write-Host '  Note      : runs as your user account while you are signed in.' -ForegroundColor DarkGray
  Write-Host '  Remove    : powershell -ExecutionPolicy Bypass -File .\track-absolver.ps1 -Uninstall' -ForegroundColor DarkGray
  Write-Host '  Run once  : powershell -ExecutionPolicy Bypass -File .\track-absolver.ps1' -ForegroundColor DarkGray
  Write-Host ''
}

function Uninstall-TrackerTask {
  $removed = $false
  if (Get-TaskModuleAvailable) {
    $existing = Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue
    if ($existing) {
      Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
      $removed = $true
    }
  }
  if (-not $removed) {
    & schtasks.exe /Query /TN $TaskName 2>$null | Out-Null
    if ($LASTEXITCODE -eq 0) {
      & schtasks.exe /Delete /TN $TaskName /F | Out-Null
      if ($LASTEXITCODE -ne 0) {
        throw 'Could not remove the scheduled task.'
      }
      $removed = $true
    }
  }

  Write-Host ''
  if ($removed) {
    Write-Host ('  Removed scheduled task "' + $TaskName + '". No more automatic checks will run.') -ForegroundColor Green
  } else {
    Write-Host ('  No scheduled task named "' + $TaskName + '" was installed.') -ForegroundColor Yellow
  }
  Write-Host '  Your tracker-state.json and tracker-status.js were left untouched.' -ForegroundColor DarkGray
  Write-Host ''
}

function Get-SteamPrice {
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
  $headers = @{
    'User-Agent' = 'AbsolverSaleTracker/1.0 (local calendar tracker)'
    'Accept'     = 'application/json'
  }
  $response = Invoke-WebRequest -Uri $ApiUrl -UseBasicParsing -Headers $headers -TimeoutSec 30
  $text = [string]$response.Content
  $text = $text.TrimStart([char]0xFEFF)
  $json = $text | ConvertFrom-Json
  $entry = $json.PSObject.Properties[$AppId]
  if (-not $entry) { throw 'Unexpected Steam response: app entry is missing.' }
  $payload = $entry.Value
  if (-not $payload -or -not $payload.success -or -not $payload.data) {
    throw 'Steam did not return data for Absolver (app 473690).'
  }
  $po = $payload.data.price_overview
  if (-not $po) {
    throw 'Steam returned no price overview for Absolver. The game may be unavailable on the US storefront.'
  }
  $currency = [string]$po.currency
  if (-not $currency) { $currency = 'USD' }
  $initialCents = [int]$po.initial
  $finalCents   = [int]$po.final
  $discount     = [int]$po.discount_percent
  $initialText  = [string]$po.initial_formatted
  $finalText    = [string]$po.final_formatted
  if (-not $initialText) { $initialText = Format-Money -Cents $initialCents -Currency $currency }
  if (-not $finalText)   { $finalText   = Format-Money -Cents $finalCents   -Currency $currency }

  return [pscustomobject][ordered]@{
    onSale          = [bool]($discount -gt 0)
    discountPercent = $discount
    finalFormatted  = $finalText
    finalPrice      = $finalCents
    initialFormatted = $initialText
    regularPrice    = $initialCents
    currency        = $currency
  }
}

# --- Scheduled task management -------------------------------------------------

if ($Uninstall) {
  Uninstall-TrackerTask
  exit 0
}

if ($Install) {
  Install-TrackerTask -TimeText $At
  exit 0
}

# --- One price check -----------------------------------------------------------

try {
  $price = Get-SteamPrice
} catch {
  $message = $_.Exception.Message
  if (-not $Quiet) {
    Write-Host ''
    Write-Host '  Absolver price check failed.' -ForegroundColor Red
    Write-Host ('  ' + $message) -ForegroundColor Red
    Write-Host '  tracker-state.json and tracker-status.js were not changed.' -ForegroundColor DarkGray
    Write-Host ''
  } else {
    [Console]::Error.WriteLine('AbsolverSaleTracker: ' + $message)
  }
  exit 1
}

$stamp = [DateTime]::UtcNow.ToString('yyyy-MM-ddTHH:mm:ssZ', $Invariant)

# Load previous state. A missing file means this is a fresh start.
$prev = $null
if (Test-Path -LiteralPath $StatePath) {
  try {
    $rawState = Get-Content -LiteralPath $StatePath -Raw -Encoding UTF8
    $prev = $rawState | ConvertFrom-Json
  } catch {
    if (-not $Quiet) {
      Write-Host ('  Could not read tracker-state.json: ' + $_.Exception.Message) -ForegroundColor Red
      Write-Host '  Fix or remove the file, then run the check again. Nothing was overwritten.' -ForegroundColor DarkGray
    } else {
      [Console]::Error.WriteLine('AbsolverSaleTracker: tracker-state.json is unreadable.')
    }
    exit 1
  }
}

$hasPrev       = $false
$prevOnSale    = $false
$prevCut       = 0
$prevSaleSince = $null
$prevSaleEnd   = $null
$prevCount     = 0
$history       = @()
$events        = @()

if ($null -ne $prev) {
  if ($null -ne $prev.lastCheckedAt) { $hasPrev = $true }
  if ($null -ne $prev.onSale) { $prevOnSale = [bool]$prev.onSale }
  if ($null -ne $prev.discountPercent) { $prevCut = [int]$prev.discountPercent }
  # PowerShell 7's ConvertFrom-Json auto-parses ISO timestamps into DateTime
  # objects. Always normalise them back to UTC ISO-8601 before reusing them,
  # otherwise ConvertTo-Json would write culture-specific strings like
  # "12/17/2026 19:54:13" and the page would misread the times.
  if ($null -ne $prev.saleSince) { $prevSaleSince = ConvertTo-IsoUtcString $prev.saleSince }
  if ($prev.PSObject.Properties['saleEnd'] -and $null -ne $prev.saleEnd) { $prevSaleEnd = ConvertTo-IsoUtcString $prev.saleEnd }
  if ($null -ne $prev.checkCount) { $prevCount = [int]$prev.checkCount }
  if ($null -ne $prev.history) { $history = @($prev.history) }
  if ($null -ne $prev.events) { $events = @($prev.events) }
}

$onSale = [bool]$price.onSale
$cut    = [int]$price.discountPercent
$newEvents = @()

$record = [pscustomobject][ordered]@{
  at              = $stamp
  onSale          = $onSale
  discountPercent = $cut
  price           = [string]$price.finalFormatted
  regular         = [string]$price.initialFormatted
}

$eventAt = $stamp
if (-not $hasPrev) {
  if ($onSale) {
    $msg = 'First tracked check: on sale, -' + $cut + '% off (' + $price.finalFormatted + ').'
  } else {
    $msg = 'First tracked check: regular price ' + $price.initialFormatted + '.'
  }
  $newEvents += [pscustomobject][ordered]@{ at = $eventAt; type = 'first-check'; message = $msg }
} elseif (-not $prevOnSale -and $onSale) {
  $newEvents += [pscustomobject][ordered]@{ at = $eventAt; type = 'sale-started'; message = ('Sale started: -' + $cut + '% off (' + $price.finalFormatted + ').') }
} elseif ($prevOnSale -and -not $onSale) {
  $newEvents += [pscustomobject][ordered]@{ at = $eventAt; type = 'sale-ended'; message = ('Sale ended: back to regular price (' + $price.initialFormatted + ').') }
} elseif ($prevOnSale -and $onSale -and ($cut -ne $prevCut)) {
  $newEvents += [pscustomobject][ordered]@{ at = $eventAt; type = 'discount-changed'; message = ('Discount changed from -' + $prevCut + '% to -' + $cut + '% (' + $price.finalFormatted + ').') }
}

# Start time of the current sale: keep the existing one while the sale continues.
$saleSince = $null
if ($onSale) {
  if ($prevOnSale -and $prevSaleSince) {
    $saleSince = $prevSaleSince
  } else {
    $saleSince = $stamp
  }
}

# Announced end for a known promotion (only the Winter Sale 2026 is mapped);
# future sales stay null until an end is known or supplied in state.
$saleEnd = $null
if ($onSale -and $saleSince) {
  if ($prevOnSale -and $prevSaleEnd -and ($prevSaleSince -eq $saleSince)) {
    $saleEnd = $prevSaleEnd
  } elseif ($KnownSaleEnds.ContainsKey([string]$saleSince)) {
    $saleEnd = [string]$KnownSaleEnds[[string]$saleSince]
  }
}

$checkCount = $prevCount + 1
$history += $record
if ($history.Count -gt 14) {
  $history = @($history[($history.Count - 14)..($history.Count - 1)])
}
if ($newEvents.Count -gt 0) {
  $events += $newEvents
  if ($events.Count -gt 20) {
    $events = @($events[($events.Count - 20)..($events.Count - 1)])
  }
}

$state = [pscustomobject][ordered]@{
  schema           = 1
  lastCheckedAt    = $stamp
  onSale           = $onSale
  discountPercent  = $cut
  finalFormatted   = [string]$price.finalFormatted
  finalPrice       = [int]$price.finalPrice
  initialFormatted = [string]$price.initialFormatted
  regularPrice     = [int]$price.regularPrice
  currency         = [string]$price.currency
  saleSince        = $saleSince
  saleEnd          = $saleEnd
  checkCount       = $checkCount
  history          = $history
  events           = $events
}

$stateJson  = $state | ConvertTo-Json -Depth 8
$statusJson = $state | ConvertTo-Json -Depth 8 -Compress

[System.IO.File]::WriteAllText($StatePath, $stateJson + [Environment]::NewLine, $Utf8NoBom)
[System.IO.File]::WriteAllText($StatusPath, 'window.ABSOVER_TRACKER = ' + $statusJson + ';' + [Environment]::NewLine, $Utf8NoBom)

if (-not $Quiet) {
  Write-Host ''
  Write-Host ('  Absolver - Steam US price check  ' + $stamp) -ForegroundColor Cyan
  if ($onSale) {
    Write-Host ('  ON SALE   -' + $cut + '%   ' + $price.finalFormatted + '   (regular ' + $price.initialFormatted + ')') -ForegroundColor Green
    if ($saleEnd) {
      Write-Host ('  Scheduled end : ' + $saleEnd + ' (Steam promotion end)') -ForegroundColor DarkGray
    }
  } else {
    Write-Host ('  REGULAR PRICE   ' + $price.initialFormatted + '   (no discount)') -ForegroundColor Yellow
  }
  foreach ($ev in $newEvents) {
    Write-Host ('  * ' + $ev.message)
  }
  Write-Host ('  Checks logged : ' + $checkCount) -ForegroundColor DarkGray
  Write-Host ('  Updated       : ' + $StatusPath) -ForegroundColor DarkGray
  Write-Host ('                  ' + $StatePath) -ForegroundColor DarkGray
  Write-Host '  Reload index.html to see the live result.' -ForegroundColor DarkGray
  Write-Host ''
}
exit 0
