# AGENTS_HIZLI.md testi: kartin "Exit code -> action" tablosu betiklerdeki gercek exit kodlariyla birebir ayni mi.
# Kart betikten kayarsa bu test KIRMIZI olur. Calistirma: powershell -NoProfile -ExecutionPolicy Bypass -File tests\test_agents_hizli.ps1
$ErrorActionPreference = 'Stop'
$kok = Split-Path -Parent $PSScriptRoot
$kart = Get-Content -LiteralPath (Join-Path $kok 'AGENTS_HIZLI.md') -Encoding UTF8
$script:Kalan = 0
function Dogrula { param([string]$Ad, [bool]$Kosul) if ($Kosul) { Write-Host "  GECTI  $Ad" } else { $script:Kalan++; Write-Host "  KALDI  $Ad" -ForegroundColor Red } }

$tablo = @{}
foreach ($satir in $kart) {
    if ($satir -match '^\| `([a-z_]+)\.ps1` \| (\d+) \|') {
        if (-not $tablo.ContainsKey($Matches[1])) { $tablo[$Matches[1]] = New-Object System.Collections.Generic.List[int] }
        $tablo[$Matches[1]].Add([int]$Matches[2])
    }
}
Dogrula 'kartta uc betigin tablosu var' ($tablo.Keys.Count -eq 3)
foreach ($ad in @('geri_al_zamanlayici', 'rdp_tailscale_kilit', 'rustdesk_tailscale_kilit')) {
    $kaynak = Get-Content -LiteralPath (Join-Path $kok "araclar\$ad.ps1") -Raw -Encoding UTF8
    $gercek = @([regex]::Matches($kaynak, '(?m)^\s*exit (\d+)\s*$') | ForEach-Object { [int]$_.Groups[1].Value } | Sort-Object -Unique)
    $kartta = @($tablo[$ad] | Sort-Object -Unique)
    Dogrula ("$ad : kart kodlari = betik kodlari (" + ($gercek -join ',') + ')') (($gercek -join ',') -eq ($kartta -join ','))
}
Dogrula 'GEMINI.md, CLAUDE.md AGENTS.md ye bagli' ((Get-Content -LiteralPath (Join-Path $kok 'GEMINI.md') -Raw) -match '@AGENTS\.md' -and (Get-Content -LiteralPath (Join-Path $kok 'CLAUDE.md') -Raw) -match '@AGENTS\.md')
if ($script:Kalan -gt 0) { exit 1 }
exit 0
