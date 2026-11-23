# denetim.ps1 testi: sahte klasorlerle (gercek depoya dokunmaz). Cikis 0 = hepsi gecti.
# Calistirma: powershell -NoProfile -ExecutionPolicy Bypass -File tests\test_denetim.ps1
$ErrorActionPreference = 'Stop'
$betik = Join-Path $PSScriptRoot '..\araclar\denetim.ps1'
$script:Gecen = 0
$script:Kalan = 0
function Dogrula {
    param([string]$Ad, [bool]$Kosul, [string]$Not = '')
    if ($Kosul) { $script:Gecen++; Write-Host "  GECTI  $Ad" }
    else { $script:Kalan++; Write-Host "  KALDI  $Ad  $Not" -ForegroundColor Red }
}
$ana = Join-Path ([System.IO.Path]::GetTempPath()) ('denetim_test_' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $ana -Force | Out-Null
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Yeni-Kok {
    param([string]$Ad, [string]$Dosya, [string]$Icerik, [byte[]]$Bayt = $null)
    $k = Join-Path $ana $Ad
    New-Item -ItemType Directory -Path $k -Force | Out-Null
    if ($Dosya -ne '') {
        $yol = Join-Path $k $Dosya
        if ($Bayt) { [System.IO.File]::WriteAllBytes($yol, $Bayt) } else { [System.IO.File]::WriteAllText($yol, $Icerik, $utf8) }
    }
    return $k
}
function Kos {
    param([string]$Kok)
    $cikti = & powershell -NoProfile -ExecutionPolicy Bypass -File $betik -Hizli -Kok $Kok
    return @{ Kod = $LASTEXITCODE; Cikti = ($cikti -join "`n") }
}

Write-Host '[1] Temiz klasor'
$r = Kos (Yeni-Kok 'temiz' 'a.md' "merhaba`nuzak masaustu`n")
Dogrula 'temiz klasor cikis 0' ($r.Kod -eq 0) $r.Cikti
Dogrula 'tek SONUC satiri GECTI' ($r.Cikti -match 'SONUC: GECTI')

Write-Host '[2] Gizli Unicode (bidi, sifir genislik)'
$r = Kos (Yeni-Kok 'bidi' 'a.md' ("selam " + [char]0x202E + "gizli`n"))
Dogrula 'bidi karakteri KIRMIZI, cikis 1' ($r.Kod -eq 1) $r.Cikti
Dogrula 'icerik basilmadi, dosya:satir var' ($r.Cikti -match 'a\.md:1:')
$r = Kos (Yeni-Kok 'zw' 'a.md' ("sel" + [char]0x200B + "am`n"))
Dogrula 'sifir genislik KIRMIZI' ($r.Kod -eq 1) $r.Cikti

Write-Host '[3] Kontrol baytlari'
$r = Kos (Yeni-Kok 'esc' 'a.md' '' ([byte[]](65, 27, 91, 49, 109, 10)))
Dogrula 'ESC baytlari KIRMIZI' ($r.Kod -eq 1) $r.Cikti
$r = Kos (Yeni-Kok 'sifirbayt' 'a.json' '' ([byte[]](123, 0, 125, 10)))
Dogrula 'NUL baytlari KIRMIZI' ($r.Kod -eq 1) $r.Cikti

Write-Host '[4] Kisisel yol ve e-posta'
$r = Kos (Yeni-Kok 'yol' 'a.md' ("yol: C:" + '\Users\' + "Ayse\Desktop`n"))
Dogrula 'kisisel yol KIRMIZI' ($r.Kod -eq 1) $r.Cikti
Dogrula 'yol degeri cikti icinde yok' ($r.Cikti -notmatch 'Ayse')
$r = Kos (Yeni-Kok 'yer' 'a.md' ("yol: C:" + '\Users\' + "<ad>\Desktop ve C:" + '\Users\' + "Public`n"))
Dogrula 'yer tutucu yol gecer' ($r.Kod -eq 0) $r.Cikti
$r = Kos (Yeni-Kok 'eposta' 'a.md' ("yaz: biri" + '@' + "ornekalan.org`n"))
Dogrula 'ozel e-posta KIRMIZI' ($r.Kod -eq 1) $r.Cikti
$r = Kos (Yeni-Kok 'noreply' 'a.md' ("yaz: 1234+kisi@users.noreply.github.com`n"))
Dogrula 'noreply e-posta gecer' ($r.Kod -eq 0) $r.Cikti

Write-Host '[5] PowerShell dosyalari'
$r = Kos (Yeni-Kok 'psbom' 'a.ps1' ("# t`nWrite-Host 'g" + [char]0x00FC + "zel'`n"))
Dogrula 'ASCII disi + BOM yok KIRMIZI' ($r.Kod -eq 1) $r.Cikti
$k = Yeni-Kok 'psbomlu' 'a.ps1' ''  ([byte[]](0xEF, 0xBB, 0xBF) + $utf8.GetBytes("# t`nWrite-Host 'g" + [char]0x00FC + "zel'`n"))
$r = Kos $k
Dogrula 'ASCII disi + BOM gecer' ($r.Kod -eq 0) $r.Cikti
$r = Kos (Yeni-Kok 'pshata' 'a.ps1' "if ( {`n")
Dogrula 'sozdizimi hatasi KIRMIZI' ($r.Kod -eq 1) $r.Cikti

Write-Host '[6] Hatali girdi'
$r = Kos (Join-Path $ana 'yok_boyle_klasor')
Dogrula 'olmayan kok cikis 3' ($r.Kod -eq 3) $r.Cikti
$r = Kos (Yeni-Kok 'utf8' 'a.md' '' ([byte[]](65, 0xC3, 0x28, 10)))
Dogrula 'gecersiz UTF-8 KIRMIZI' ($r.Kod -eq 1) $r.Cikti

Write-Host '[7] Gercek depo'
$depo = Split-Path -Parent $PSScriptRoot
$r = Kos $depo
Dogrula 'gercek depo GECTI (takipli izin dosyasi yok, gizli karakter yok)' ($r.Kod -eq 0) $r.Cikti

Remove-Item -LiteralPath $ana -Recurse -Force -ErrorAction SilentlyContinue
Write-Host ("Gecen: {0}  Kalan: {1}" -f $script:Gecen, $script:Kalan)
if ($script:Kalan -gt 0) { exit 1 }
exit 0
