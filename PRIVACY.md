# Privacy / Gizlilik

## English (authoritative)

**Short version: ozel-uzak-masaustu has no telemetry. Its scripts use the network only for the downloads listed below, and only from the hosts listed below.** Nothing about you, your machine or your data is uploaded.

### What the scripts fetch
| Host | What | Which script, when |
|---|---|---|
| none | the scripts in this repository make no network request of their own | `araclar/*.ps1` |

The scripts download nothing and send nothing: no account, no usernames, no system information, no usage data. (When your agent installs Tailscale or RustDesk, it follows `REHBER.md` and downloads only from the official sites listed in `AGENTS.md`, with your approval; that download is between you and those sites.)

### What it does not do
No telemetry or analytics, no crash reports, no update check, no accounts or cookies, no network ports opened (the guide never opens a router port). The scripts call the local `tailscale` command (for example `tailscale status`) and Windows tools; Tailscale and RustDesk have their own networking and privacy terms, which are not part of this repository.

### What stays on your computer
The agent notebook `DURUM.md` and `BAGLANTI_KARTI.md` in your copy of the folder (never passwords), firewall backups and logs of the safety-net script, and the agent bridge data under `%LOCALAPPDATA%\dogrudan-uzak-masaustu\`. Logs can contain your folder path: remove it before you post a log in an issue.

### Outside our scripts
- GitHub processes what you post here (issues, pull requests, stars) under the GitHub Privacy Statement; it is public.
- Tailscale and RustDesk collect and process data under their own policies, not this one.

### Check it yourself (a few seconds, nothing is downloaded)
Every network call in the code: `Select-String -Path araclar\*.ps1 -Pattern 'Invoke-WebRequest|Invoke-RestMethod|curl|wget|WebClient|TcpClient|UdpClient|HttpClient'`. Expected today: no match. If you find a call that is not listed here, please report it as in `SECURITY.md`. When a release adds a host, this file is updated in the same change.

## Türkçe

**Kısaca: ozel-uzak-masaustu'da telemetri yok. Betikler ağı yalnız aşağıdaki indirmeler için, yalnız aşağıdaki adreslerden kullanır.** Sizin, makinenizin ya da verinizin hiçbir bilgisi yüklenmez.

### Betiklerin indirdikleri
| Adres | Ne | Hangi betik, ne zaman |
|---|---|---|
| yok | bu depodaki betikler kendi başlarına ağ isteği yapmaz | `araclar/*.ps1` |

Betikler hiçbir şey indirmez, hiçbir şey göndermez: hesap, kullanıcı adı, sistem bilgisi, kullanım verisi yok. (Ajanınız Tailscale ya da RustDesk kurarken `REHBER.md`'yi izler ve yalnız `AGENTS.md`'deki resmî sitelerden, sizin onayınızla indirir; bu indirme sizinle o siteler arasındadır.)

### Yapmadıkları
Telemetri/analitik yok, çökme raporu yok, güncelleme denetimi yok, hesap ya da çerez yok, ağ portu açmaz. Betikler yerel `tailscale` komutunu (ör. `tailscale status`) ve Windows araçlarını çağırır; Tailscale ve RustDesk'in kendi ağ ve gizlilik koşulları vardır, bu deponun parçası değildir.

### Bilgisayarınızda kalanlar
Klasör kopyanızdaki ajan defteri `DURUM.md` ve `BAGLANTI_KARTI.md` (parola asla), güvenlik ağı betiğinin duvar yedekleri ve günlükleri ve `%LOCALAPPDATA%\dogrudan-uzak-masaustu\` altındaki ajan köprüsü verisi. Günlüklerde klasör yolunuz olabilir: issue'ya günlük koymadan önce silin.

### Betiklerimizin dışında
- Burada paylaştığınız (issue, PR, yıldız) GitHub tarafından GitHub Gizlilik Bildirimi'ne göre işlenir ve herkese açıktır.
- Tailscale ve RustDesk veriyi kendi politikalarına göre işler, bu metne göre değil.

### Kendiniz denetleyin (birkaç saniye, hiçbir şey indirilmez)
Koddaki bütün ağ çağrıları: `Select-String -Path araclar\*.ps1 -Pattern 'Invoke-WebRequest|Invoke-RestMethod|curl|wget|WebClient|TcpClient|UdpClient|HttpClient'`. Bugün beklenen: eşleşme yok. Listede olmayan bir çağrı bulursanız `SECURITY.md`'deki gibi bildirin. Bir sürüm yeni adres eklerse bu dosya aynı değişiklikte güncellenir.
