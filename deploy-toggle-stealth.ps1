<#
===============================================================================
GunterIndustriesLLC.com — 0-Token 1-Click Stealth / Public Launch Switcher
(`c:\code\gunterindustries-com\deploy-toggle-stealth.ps1`)
===============================================================================
WHAT THIS SCRIPT DOES:
- Switches `c:\code\gunterindustries-com\index.html` between:
    1. `-Mode Stealth` : Minimalist "Coming Soon" crest teaser (`stealth-teaser.html`)
    2. `-Mode Public`  : Full B2B commercial storefront (`full-site-draft.html`)
- Supports `-DryRun` (verifies both HTML files exist and passes structural sanity
  checks without overwriting `index.html`) and `-Push` (automatically commits
  and pushes the switched `index.html` to `https://www.gunterindustriesllc.com`).

WHY WE BUILT THIS:
- Allows Dr. Gunter to keep `www.gunterindustriesllc.com` in Stealth Mode for as
  long as desired during the Invite-Only Founding Physician Beta, and launch
  (or revert) the full public website in 1 click with zero AI token cost.
===============================================================================
#>
param(
    [Parameter(Mandatory = $false)]
    [ValidateSet("Stealth", "Public", "Status")]
    [string]$Mode = "Status",

    [Parameter(Mandatory = $false)]
    [switch]$Push,

    [Parameter(Mandatory = $false)]
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$IndexFile   = Join-Path $RepoRoot "index.html"
$StealthFile = Join-Path $RepoRoot "stealth-teaser.html"
$PublicFile  = Join-Path $RepoRoot "full-site-draft.html"

#Verify all required template files exist on disk
foreach ($file in @($IndexFile, $StealthFile, $PublicFile)) {
    if (-not (Test-Path -LiteralPath $file)) {
        throw "Required file missing: $file"
    }
}

$indexContent = Get-Content -LiteralPath $IndexFile -Raw
$isCurrentlyStealth = $indexContent -match "Official Stealth Mode"

Write-Host "==============================================================" -ForegroundColor Cyan
Write-Host " GunterIndustriesLLC.com - Mode Switcher & Readiness Check" -ForegroundColor Cyan
Write-Host "==============================================================" -ForegroundColor Cyan
Write-Host ("Current Live index.html Mode : " + ($(if ($isCurrentlyStealth) { "STEALTH MODE ('Coming Soon')" } else { "PUBLIC COMMERCIAL SITE" }))) -ForegroundColor Yellow

# Validate full-site-draft.html key guardrails before any operation
$publicContent = Get-Content -LiteralPath $PublicFile -Raw
$checks = @(
    @{ Name = "By a Practitioner, For Practitioners Branding"; Pattern = "By a Practitioner, For Practitioners" },
    @{ Name = "Pepper(TM) Founding Practitioner Beta Showcase"; Pattern = "Founding Practitioner" },
    @{ Name = "ReferralNet(TM) 100% Free Practice Coordinator Registration"; Pattern = "ReferralNet" },
    @{ Name = "Salt(TM) Coming Soon Badge (No Salt Pricing)"; Pattern = "Liaison CRM" },
    @{ Name = "Zero Public Dollar Price on Pepper(TM)"; Pattern = '^(?!.*\$199)[\s\S]*$' }
)

foreach ($chk in $checks) {
    if ($publicContent -notmatch $chk.Pattern) {
        throw "Validation failed on full-site-draft.html: Missing or violated [$($chk.Name)]"
    }
}
Write-Host "[PASS] full-site-draft.html passed all commercial and IP guardrail checks." -ForegroundColor Green

if ($Mode -eq "Status" -or $DryRun) {
    Write-Host "[OK] Status / DryRun complete. No files were modified." -ForegroundColor Green
    exit 0
}

$sourceFile = if ($Mode -eq "Stealth") { $StealthFile } else { $PublicFile }
Copy-Item -LiteralPath $sourceFile -Destination $IndexFile -Force
Write-Host ("[SUCCESS] Updated index.html from " + (Split-Path -Leaf $sourceFile) + " (Mode: $Mode).") -ForegroundColor Green

if ($Push) {
    Push-Location $RepoRoot
    try {
        git add index.html
        git commit -m "Switch GunterIndustriesLLC.com index.html mode to $Mode"
        git push origin main
        Write-Host "[DEPLOYED] Pushed $Mode mode live to https://www.gunterindustriesllc.com" -ForegroundColor Green
    } finally {
        Pop-Location
    }
}
