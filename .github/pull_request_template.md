<!-- One language is enough (English or Turkish); a maintainer adds the other. Tek dil yeter. Draft is fine. Taslak PR olur. -->

## What changes / Ne değişiyor
<!-- 1-3 sentences / 1-3 cümle -->

## Kind / Tür
- [ ] Docs or script / Belge ya da betik
- [ ] Behaviour change / Davranış değişikliği
- [ ] Test report from another setup / Başka kurulumda test raporu

## Evidence / Kanıt
Label each claim: [measured] [read] [computed] [user-reported] [guess] ([ölçtüm] [okudum] [hesap] [kullanıcı bildirdi] [tahmin]).
<!-- paste the log or numbers, or write "none" / günlük ya da sayıyı yapıştırın, yoksa "yok" -->

## Checks / Kontroller
- [ ] `powershell -NoProfile -ExecutionPolicy Bypass -File araclar\denetim.ps1 -Hizli` result / sonuç: <!-- GECTI -->
- [ ] No personal paths, names, e-mails (use the GitHub no-reply address), passwords or tokens / Kişisel yol, ad, e-posta, parola, token yok
- [ ] Safety rules and the default (dry-run) behaviour unchanged: no router port, Tailscale range only, approval classes in `AGENTS.md` / Güvenlik kuralları ve varsayılan (kuru çalışma) davranış değişmedi
