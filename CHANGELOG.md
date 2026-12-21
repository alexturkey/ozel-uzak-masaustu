# Changelog / Değişiklik günlüğü

Format: [Keep a Changelog](https://keepachangelog.com). English first, Türkçe below each entry where it matters. Evidence labels: [measured] ran it, [read] read it, [guess] not checked. To go back to an earlier state, `git revert` the commit or check out the tag of that version (there are no tags yet; the commit ids below are the reference points).

## [Unreleased]

### Changed
- `DURUM.md` (the agent's notebook) is no longer tracked, so your entries stay out of `git status`; the empty template is `DURUM.ornek.md`. If you had edited the old tracked file in a clone, back it up before `git pull`.
- Türkçe: `DURUM.md` (ajanın defteri) artık git'te izlenmiyor; boş şablon `DURUM.ornek.md`. Klonunuzdaki eski dosyayı doldurduysanız `git pull` öncesi yedekleyin.
- CI: the report-only period is over; a failing check in `.github/workflows/denetim.yml` now fails the run. [read]
- Türkçe: CI: rapor modu bitti; `.github/workflows/denetim.yml` içindeki bir kontrol kalırsa koşu artık kırmızı olur.

### Added
- Community and safety files: `SECURITY.md` (private reporting, 7-day first-reply goal, not a commitment, AI-agent prompt-injection paragraph), `CONTRIBUTING.md` (first pull request in 5 steps), `CODE_OF_CONDUCT.md`, `PRIVACY.md`, `SUPPORT.md`, issue forms (bug, environment test, question/idea; blank issues off), pull request template, `.github/release.yml`, Dependabot for GitHub Actions. [read]
- Agent files: `AGENTS_HIZLI.md` (quick card with an exit code table), `llms.txt`, `GEMINI.md`, `.github/copilot-instructions.md`, `.aider.conf.yml`; all point to `AGENTS.md`, nothing is copied. `tests\test_agents_hizli.ps1` fails if the card and the scripts' exit codes drift apart. [measured]
- `araclar\denetim.ps1 -Hizli`: quick read-only check (hidden or bidirectional Unicode, control bytes, personal paths and private e-mails, PowerShell syntax and BOM rule, no tracked agent permission file); `tests\test_denetim.ps1` (18 checks). [measured]
- CI: `.github/workflows/denetim.yml` (pull_request, `contents: read`, action pinned to a commit SHA, report mode). [read]
- `.github/repo_kapi.json`: one settings file for the repository standard (kit version 1).
- README: quick start and a first-screen line for AI agents.
- Türkçe: topluluk ve güvenlik dosyaları, ajan kartı ve ajan yönlendirme dosyaları, hızlı denetim betiği ve testleri, CI, ayar dosyası, README'ye hızlı başlangıç.

### Changed
- `.claude/settings.json` is no longer tracked (an agent permission file must not ship in the repository; users add their own). The same narrow rules are kept as an example in `docs/claude_settings.ornek.json`; `.gitignore` ignores `.claude/settings*.json` and `.mcp.json`. `REHBER.md` step 6b and `KOPRU.md` now say "copy the example yourself". Behaviour of the scripts is unchanged. [read]
- Türkçe: `.claude/settings.json` artık depoda izlenmez; örnek `docs/claude_settings.ornek.json` içinde; REHBER 6b ve KOPRU buna göre güncellendi.

## 2026-11-11 (first commits, no release tag)
- `66ad18c` Bridge: open/close option, service option and review fixes. [read]
- `1f7afe4` Agent bridge: the agents on the two computers exchange messages and files. [read]
- `77634d0` Review suggestions: test plan text, use-policy sentence, test note. [read]
- `7f30b05` `THIRD_PARTY.md` and `ETHICS.md` added. [read]
- `8b3cb9b` First version: guide, agent rules, scripts and tests. [read]
