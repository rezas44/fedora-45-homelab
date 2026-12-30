# 🎯 18 Setup plan

🏠 [README](../README.md) · ⬅️ [🩺 17 Troubleshooting](17-troubleshooting.md) · [👤 19 Fill in Dossier](19-dossier-profile.md) ➡️

## 🎯 What

Four short sessions, then you stop. After session 2 you already work with it.

## 💡 The approach

A setup like this can eat every free evening. These four rules prevent that:

1. **Work comes first.** Applications, papers and simulations are the goal. The servers are a tool.
2. **One session, one result.** Each session below ends with something you use. Stop there, even if there is time left.
3. **Then freeze.** After session 4, add nothing for 30 days. Write ideas into a list ([chapter 22](22-improving.md)).
4. **An app must earn its place.** If you haven't opened it for a month, remove it.

The times are rough guesses for someone doing this for the first time.

## 🛟 Session 1: safe (about 1½ hours)

Your data is already in there, so this comes first.

- [ ] Copy the repository to both servers: [chapter 14](14-backups.md), step 1
- [ ] Compare the running files with the repository: [chapter 00](00-overview.md), last section
- [ ] Move Caddy to one file per site: [chapter 12](12-caddy.md), the folded part of step 2
- [ ] Nightly backup, and one by hand: [chapter 14](14-backups.md), steps 1 and 2
- [ ] List the laptop folders that exist nowhere else: [chapter 14](14-backups.md), step 3
- [ ] Practise one restore: [chapter 14](14-backups.md), step 5
- [ ] Secrets into the password manager, recovery sheet on paper: [chapter 21](21-emergencies.md)
- [ ] Alerts on your phone: [chapter 16](16-maintenance.md)
- [ ] Reboot both servers. Two minutes later, `homelab` shows everything running

✅ **Done when** your phone shows a test message and `homelab` says "everything works" on both servers.

## 📮 Session 2: useful (about 2½ hours)

- [ ] Fill in Dossier: [chapter 19](19-dossier-profile.md)
- [ ] `homelab install searxng`
- [ ] Finish Open WebUI: [chapter 20](20-open-webui-setup.md)

✅ **Done when** one real application is written in Dossier, and the Researcher answered one real question with links.

**From here on, use it for a week before you go on.**

## 👀 Session 3: informed (about 1 hour)

- [ ] `homelab install changedetection`, add five pages that matter now, and its alerts on your phone
- [ ] `homelab install freshrss`, and add three feeds
- [ ] Zotero on the laptop: [its page](../apps/laptop-tools/README.md)

✅ **Done when** a deadline or a paper reached you without searching for it.

## 🔬 Session 4: simulating (about 2 hours, mostly downloads)

- [ ] [simlab](../simulation/simlab/README.md): build it, run the three examples
- [ ] [Quantum ESPRESSO](../simulation/quantum-espresso/README.md): install it, run the silicon example
- [ ] Ask for SCAPS by e-mail: [its page](../simulation/scaps/README.md)

✅ **Done when** all examples say `PASS`.

## 🧊 Then freeze for 30 days

Everything else waits until you miss it:

| Install it when | Tool |
| --- | --- |
| you lost a page or a call that was deleted | [Karakeep](../apps/karakeep/README.md) |
| you searched for a certificate for the second time | [Paperless-ngx](../apps/paperless/README.md) |
| you start learning for IELTS or an interview | [Anki](../apps/anki-sync/README.md) |
| you apply for chip design jobs | [IIC-OSIC-TOOLS](../simulation/chip-design/README.md) |
| hysteresis matters in your cell | [SIMsalabim](../simulation/simsalabim/README.md) |
| a Meep run takes longer than a coffee break | [GPU optics](../simulation/gpu-fdtd/README.md) |
| you have over a thousand simulation results | [PyTorch](../simulation/gpu-lab/README.md) |
| a second person needs files from you | [Samba](../apps/samba/README.md) |
| you need the apps on the road | [remote access](deferred/remote-access.md) |

## 🔍 Things that are easy to miss

| Gap | Why it matters | Where |
| --- | --- | --- |
| Alerts through your own server | it can't report its own failure | [chapter 16](16-maintenance.md) |
| Secrets exist only on the server | without `dossier-secret`, a restored Dossier can't read its saved keys | [chapter 21](21-emergencies.md) |
| All copies in one house | fire, theft, a power surge | [chapter 14](14-backups.md), step 4 |
| The laptop is the only way in | if it dies, so do your SSH keys | [chapter 21](21-emergencies.md) |
| Container images don't update themselves | security holes stay open | [chapter 16](16-maintenance.md), monthly |
| An old laptop as server: empty battery, empty clock battery | after a power cut the clock is wrong, and HTTPS fails | [chapter 21](21-emergencies.md) |
| The desktop goes to sleep | all AI features stop | System Settings → Power Management: no automatic sleep |
| One model at a time | several apps asking at once slow each other down | [chapter 19](19-dossier-profile.md), the agent's hour |
| Fedora 45 ends in December 2027 | no security updates after that | [chapter 16](16-maintenance.md) |

🏠 [README](../README.md) · ⬅️ [🩺 17 Troubleshooting](17-troubleshooting.md) · [👤 19 Fill in Dossier](19-dossier-profile.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
