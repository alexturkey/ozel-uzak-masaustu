# denetim.ps1 : hizli depo denetimi (yalniz okur, ag yok, yonetici istemez, pencere acmaz).
# Kontroller: (1) gizli/kontrol karakteri (bidi, sifir genislik, NUL, ESC), (2) kisisel yol ve ozel e-posta,
# (3) PowerShell dosyalari ayrisiyor ve saf ASCII ya da UTF-8 BOM'lu, (4) takipli ajan izin dosyasi yok, (5) metin dosyalari gecerli UTF-8.
# Calistirma: powershell -NoProfile -ExecutionPolicy Bypass -File araclar\denetim.ps1 -Hizli
# Cikis kodlari: 0 = hepsi GECTI, 1 = en az bir kapi KIRMIZI, 3 = girdi/ortam hatasi (kok yok), 6 = bir kapi CALISMADI.
# Son satir tek bir SONUC: satiridir. Dosya icerigi basilmaz: yalniz dosya:satir ve neden.
param(
    [switch]$Hizli,
    [string]$Kok = ''
)
$ErrorActionPreference = 'Stop'
if ($Kok -eq '') { $Kok = Split-Path -Parent $PSScriptRoot }
if (-not (Test-Path -LiteralPath $Kok -PathType Container)) {
    Write-Host "HATA: kok klasor yok: $Kok"
    Write-Host 'SONUC: CALISAMADI (cikis 3): kok klasor yok'
    exit 3
}
$Kok = (Resolve-Path -LiteralPath $Kok).Path

$metinUzanti = @('.md', '.ps1', '.json', '.yml', '.yaml', '.txt', '.cmd', '.gitignore', '.gitattributes', '.toml')
$bulgu = New-Object System.Collections.Generic.List[string]
$calismayan = New-Object System.Collections.Generic.List[string]

$dosyalar = @(Get-ChildItem -LiteralPath $Kok -Recurse -File -Force -ErrorAction Stop | Where-Object {
        $_.FullName -notmatch '[\\/]\.git[\\/]' -and (
            $metinUzanti -contains $_.Extension.ToLowerInvariant() -or $metinUzanti -contains $_.Name.ToLowerInvariant())
    })

# gizli Unicode: bidi (202A-202E, 2066-2069, 061C, 200E, 200F) ve sifir genislik (200B-200D, 2060); BOM yalniz dosya basinda olur
$yasakKod = @(0x202A, 0x202B, 0x202C, 0x202D, 0x202E, 0x2066, 0x2067, 0x2068, 0x2069, 0x061C, 0x200E, 0x200F, 0x200B, 0x200C, 0x200D, 0x2060)
$yolRe = [regex]'[A-Za-z]:[\\/]Users[\\/](?<ad>[^\\/<>%$\s{"''`*|]+)'
$yolIzinli = @('public', 'default', 'kullanici', 'user', 'username', 'you', 'ad', 'name', 'ornek', 'example', 'all users')
$epostaRe = [regex]'[A-Za-z0-9._+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+'
$epostaIzinli = '(noreply\.github\.com|example\.(com|org)|users\.noreply)$'

function Bulgu-Ekle { param([string]$Dosya, [int]$Satir, [string]$Neden) $bulgu.Add(('{0}:{1}: {2}' -f $Dosya, $Satir, $Neden)) }

$strict = New-Object System.Text.UTF8Encoding($false, $true)
foreach ($d in $dosyalar) {
    $gor = $d.FullName.Substring($Kok.Length).TrimStart('\', '/')
    try {
        $bayt = [System.IO.File]::ReadAllBytes($d.FullName)
        $bomlu = ($bayt.Length -ge 3 -and $bayt[0] -eq 0xEF -and $bayt[1] -eq 0xBB -and $bayt[2] -eq 0xBF)
        # (1a) kontrol baytlari: NUL, ESC ve 0x09/0x0A/0x0D disindaki <32
        $satir = 1
        for ($i = 0; $i -lt $bayt.Length; $i++) {
            $b = $bayt[$i]
            if ($b -eq 10) { $satir++ }
            elseif ($b -lt 32 -and $b -ne 9 -and $b -ne 13) {
                Bulgu-Ekle $gor $satir ('kontrol baytu 0x{0:X2}' -f $b); break
            }
        }
        # (5) gecerli UTF-8
        try { $metin = $strict.GetString($bayt, $(if ($bomlu) { 3 } else { 0 }), $bayt.Length - $(if ($bomlu) { 3 } else { 0 })) }
        catch { Bulgu-Ekle $gor 1 'gecerli UTF-8 degil'; continue }
        # (1b) gizli Unicode
        $satirlar = $metin -split "`n"
        for ($n = 0; $n -lt $satirlar.Count; $n++) {
            $s = $satirlar[$n]
            foreach ($ch in $s.ToCharArray()) {
                $kod = [int]$ch
                if ($yasakKod -contains $kod) { Bulgu-Ekle $gor ($n + 1) ('gizli/bidi Unicode U+{0:X4}' -f $kod); break }
                if ($kod -eq 0xFEFF) { Bulgu-Ekle $gor ($n + 1) 'dosya basinda olmayan BOM (U+FEFF)'; break }
            }
            # (2) kisisel yol ve e-posta (icerik basilmaz)
            foreach ($m in $yolRe.Matches($s)) {
                if ($yolIzinli -notcontains $m.Groups['ad'].Value.ToLowerInvariant()) { Bulgu-Ekle $gor ($n + 1) 'kisisel yol deseni (X:\Users\<ad>)'; break }
            }
            foreach ($m in $epostaRe.Matches($s)) {
                if ($m.Value -notmatch $epostaIzinli) { Bulgu-Ekle $gor ($n + 1) 'e-posta deseni'; break }
            }
        }
        # (3) PowerShell: ASCII ya da BOM, ve ayrisiyor
        if ($d.Extension -ieq '.ps1') {
            $asciiDisi = $false
            foreach ($b in $bayt) { if ($b -gt 127) { $asciiDisi = $true; break } }
            if ($asciiDisi -and -not $bomlu) { Bulgu-Ekle $gor 1 'ASCII disi karakter var ama UTF-8 BOM yok (PowerShell 5.1 bozar)' }
            $hatalar = $null; $belirtec = $null
            [void][System.Management.Automation.Language.Parser]::ParseFile($d.FullName, [ref]$belirtec, [ref]$hatalar)
            if ($hatalar -and $hatalar.Count -gt 0) { Bulgu-Ekle $gor $hatalar[0].Extent.StartLineNumber 'PowerShell sozdizimi hatasi' }
        }
    }
    catch { $calismayan.Add(('{0}: okunamadi ({1})' -f $gor, $_.Exception.GetType().Name)) }
}

# (4) takipli ajan izin dosyasi (git varsa)
$git = Get-Command git -ErrorAction SilentlyContinue
if ($git -and (Test-Path -LiteralPath (Join-Path $Kok '.git'))) {
    try {
        $izlenen = @(& git -C $Kok ls-files 2>$null)
        foreach ($f in $izlenen) { if ($f -match '(^|/)\.claude/settings[^/]*\.json$' -or $f -eq '.mcp.json') { $bulgu.Add(('{0}: takipli ajan izin dosyasi (git rm --cached ve .gitignore)' -f $f)) } }
    }
    catch { $calismayan.Add('git ls-files calismadi') }
}

Write-Host ('denetim: {0} metin dosyasi tarandi' -f $dosyalar.Count)
foreach ($b in $bulgu) { Write-Host ('KIRMIZI  ' + $b) }
foreach ($c in $calismayan) { Write-Host ('CALISMADI  ' + $c) }
if ($calismayan.Count -gt 0) { Write-Host ('SONUC: CALISMADI (cikis 6): {0} kapi calisamadi, {1} bulgu' -f $calismayan.Count, $bulgu.Count); exit 6 }
if ($bulgu.Count -gt 0) { Write-Host ('SONUC: KIRMIZI (cikis 1): {0} bulgu' -f $bulgu.Count); exit 1 }
Write-Host 'SONUC: GECTI (cikis 0)'
exit 0
