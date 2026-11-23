# Contributing / Katkı

## English (authoritative)

Thank you for helping. You do not need to be an expert, and most useful changes need **no special hardware**.

**What helps most:** test reports from other Windows setups (edition, Tailscale and RustDesk versions, connection type direct or relay, result; use the Environment test issue form), clearer steps in `REHBER.md`, new rows for `SORUN_GIDERME.md`, typo fixes and measured improvements to the helper scripts.

### Your first pull request in 5 steps
1. **Fork** the repository (Fork button on GitHub), then clone your fork.
2. **Branch and change one thing**: `git switch -c fix/short-name`.
3. **Run the checks** (a few seconds, needs only Windows PowerShell 5.1, which Windows 10/11 already has): `powershell -NoProfile -ExecutionPolicy Bypass -File araclar\denetim.ps1 -Hizli` (it prints `SONUC: GECTI` or `SONUC: KIRMIZI`; tests: `tests\test_*.ps1`, they never touch real settings).
4. **Commit and push** to your fork. Use your GitHub no-reply e-mail (see "Your commit e-mail" below).
5. **Open the pull request** and fill in the short template. Not sure it is ready? Open it as a **draft**; we will say what to fix. Our goal is a first reply within 7 days: a goal of a small volunteer project, not a promise.

### What we accept and what we decline
| Accepted | Declined (with a kind reason) |
|---|---|
| A test report from another Windows setup, with the script output | Weakening a safety rule to go faster or easier (no router port opened, remote access only from the Tailscale range 100.64.0.0/10, the approval classes in `AGENTS.md`) |
| Docs, typo and translation fixes | Large binaries or anything the guide would have to download from an unlisted place |
| A script fix that shows the problem and the fix | Claims nobody ran ("should work") |
| A change that keeps the default behaviour identical, or is marked experimental and off by default | Personal paths, names, e-mails, tokens |
| A script change with a measurement or a test that shows the same behaviour | Invisible or bidirectional Unicode, obfuscated code, downloads from hosts not listed in `PRIVACY.md`, telemetry |

A decline is about the rule, never about you.

### Evidence labels (use them in the pull request and in docs)
- **[measured]** you ran it and kept the log or numbers.
- **[read]** you read it in a file or document (give the path).
- **[computed]** derived from measured numbers.
- **[user-reported]** someone else reported it; not reproduced.
- **[guess]** not checked.

Do not write "works" about something you did not run. A labelled guess is welcome; an unlabelled one is not.

### No second computer? You can still help
Read the install steps and tell us where you got stuck, fix a sentence in a translation, add a missing "what you see / what to do" row to `SORUN_GIDERME.md`, improve an error message, or run the tests. These are real contributions.

### One language is enough
Write your pull request in English or Turkish (any language is fine if that is what you have; we will cope). You do not have to write both: if your change touches a section, a maintainer writes the other language. The README has no translations yet; if one is added, `README.md` stays the source. For the license and security text, English is authoritative in every language.

### Your commit e-mail
Commits keep their e-mail in history for good. To keep your address private use the GitHub no-reply address: **GitHub > Settings > Emails > "Keep my email addresses private"**, then `git config user.email "<ID>+<username>@users.noreply.github.com"` (the ID is shown on that page). Commits with another address are accepted; our checks only warn.

### Also
- Security problems: do not open a public issue; see `SECURITY.md`.
- Working with an AI coding agent: read `AGENTS.md` (the agent never opens a router port, never asks for or stores passwords, and asks you before every state-changing step).
- Contributions are accepted under the repository's license (MIT). Tailscale and RustDesk are third-party products under their own terms (`THIRD_PARTY.md`).
- Be kind: `CODE_OF_CONDUCT.md`.

## Türkçe

Teşekkürler. Uzman olmanız gerekmez; işe yarayan değişikliklerin çoğu **özel donanım istemez**.

**En değerli katkı:** başka Windows kurulumlarında test raporu (sürüm, Tailscale ve RustDesk sürümleri, bağlantı türü doğrudan ya da röle, sonuç; Ortam testi formunu kullanın), `REHBER.md`'de daha net adımlar, `SORUN_GIDERME.md`'ye yeni satırlar, yazım düzeltmeleri ve yardımcı betiklerde ölçülmüş iyileştirmeler.

### İlk PR'ınız 5 adımda
1. Repoyu **fork'layın** (GitHub'da Fork düğmesi), fork'unuzu klonlayın.
2. **Dal açın, tek şeyi değiştirin**: `git switch -c fix/kisa-ad`.
3. **Kontrolleri çalıştırın** (birkaç saniye, yalnız Windows PowerShell 5.1 gerekir; Windows 10/11'de hazırdır): `powershell -NoProfile -ExecutionPolicy Bypass -File araclar\denetim.ps1 -Hizli` (`SONUC: GECTI` ya da `SONUC: KIRMIZI` yazar; testler: `tests\test_*.ps1`, gerçek ayara dokunmaz).
4. Fork'unuza **commit ve push**. GitHub no-reply e-postanızı kullanın (aşağıda).
5. **PR açın**, kısa şablonu doldurun. Hazır mı emin değilseniz **taslak (draft)** açın; neyi düzelteceğinizi söyleriz. Hedefimiz ilk yanıtı 7 gün içinde vermek: küçük bir gönüllü projenin hedefi, taahhüdü değil.

### Neyi alırız, neyi geri çeviririz
| Alırız | Gerekçesini nazikçe söyleyerek geri çeviririz |
|---|---|
| Başka bir Windows kurulumunda test raporu (betik çıktısıyla) | Hız ya da kolaylık için bir güvenlik kuralını zayıflatmak (modemde port açmamak, uzak erişimi yalnız Tailscale aralığından [100.64.0.0/10] vermek, `AGENTS.md`'deki onay sınıfları) |
| Belge, yazım, çeviri düzeltmesi | Büyük ikili dosya ya da rehberin listede olmayan bir yerden indirmesini gerektiren şey |
| Sorunu ve çözümü gösteren betik düzeltmesi | Kimsenin çalıştırmadığı iddia ("çalışmalı") |
| Varsayılan davranışı değiştirmeyen ya da deneysel ve varsayılan kapalı işaretli değişiklik | Kişisel yol, ad, e-posta, token |
| Aynı davranışı gösteren ölçüm ya da testli betik değişikliği | Görünmez/çift yönlü Unicode, gizlenmiş kod, `PRIVACY.md`'de olmayan adresten indirme, telemetri |

Ret kurala dairdir, size değil.

### Kanıt etiketleri (PR'da ve belgelerde kullanın)
**[ölçtüm]** çalıştırdınız, günlük/sayı elinizde; **[okudum]** dosya ya da belgede okudunuz (yolunu yazın); **[hesap]** ölçülen sayılardan türetildi; **[kullanıcı bildirdi]** başkası bildirdi, tekrarlanmadı; **[tahmin]** denenmedi. Çalıştırmadığınız şey için "çalışır" yazmayın; etiketli tahmin makbuldür.

### İkinci bilgisayarınız yok mu? Yine de yardım edebilirsiniz
Kurulum adımlarını okuyup nerede takıldığınızı söylemek, bir çeviride cümle düzeltmek, `SORUN_GIDERME.md`'na eksik bir "ne görürsünüz / ne yapılır" satırı eklemek, bir hata mesajını netleştirmek ya da testleri çalıştırmak gerçek katkıdır.

### Tek dil yeter
PR'ınızı İngilizce ya da Türkçe yazın (elinizdeki dil neyse o da olur). İkisini birden yazmanız gerekmez: değişiklik bir bölüme dokunuyorsa diğer dili bakımcı yazar. README'nin henüz çevirisi yok; eklenirse kaynak `README.md` kalır. Lisans ve güvenlik metninde her dilde İngilizce esastır.

### Commit e-postanız
Commit'teki e-posta geçmişte kalıcıdır. Gizli kalması için GitHub no-reply adresini kullanın: **GitHub > Settings > Emails > "Keep my email addresses private"**, sonra `git config user.email "<ID>+<kullanici>@users.noreply.github.com"` (ID aynı sayfada yazar). Başka adresli commit de kabul edilir; kontrollerimiz yalnız uyarır.

### Ayrıca
Güvenlik sorunu: herkese açık issue açmayın, `SECURITY.md`. Yapay zeka ajanıyla çalışıyorsanız `AGENTS.md` (ajan modemde port açmaz, parola istemez ya da saklamaz ve durumu değiştiren her adımdan önce size sorar). Katkılar deponun lisansı (MIT) altında kabul edilir. Tailscale ve RustDesk üçüncü taraf ürünlerdir, kendi koşullarındadır (`THIRD_PARTY.md`). Nazik olun: `CODE_OF_CONDUCT.md`.
