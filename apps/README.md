# 🧩 Apps

🏠 [README](../README.md)

Each folder is one app that you can add or leave out. Install any of them with `homelab install <name>`; [chapter 15](../docs/15-adding-an-app.md) explains it. When to add which: [the setup plan](../docs/18-setup-plan.md).

## 1️⃣ First: research and progress

| | App | What it does for you | Limit | Address |
| :---: | --- | --- | ---: | --- |
| 🔎 | [SearXNG](searxng/README.md) | private web search, and the Researcher's access to the web | 512 MB | `search` |
| 👀 | [changedetection.io](changedetection/README.md) | tells you when a scholarship, lab or job page changes | 512 MB | `watch` |
| 📰 | [FreshRSS](freshrss/README.md) | new papers, scholarship and job feeds in one list | 384 MB | `feeds` |
| ✍️ | [Zotero and LaTeX](laptop-tools/README.md) | references, CV and papers, on the laptop | none | |

JupyterLab with the device simulators is in [`simulation/simlab`](../simulation/simlab/README.md).

## 2️⃣ Second: organise and learn

| | App | What it does for you | Limit | Address |
| :---: | --- | --- | ---: | --- |
| 📚 | [Karakeep](karakeep/README.md) | keeps a copy of pages and papers, searchable | 2.3 GB | `keep` |
| 🗃️ | [Paperless-ngx](paperless/README.md) | transcripts, certificates and letters, searchable | 2.1 GB | `papers` |
| 🧠 | [Anki sync](anki-sync/README.md) | flashcards for IELTS and interviews | 256 MB | `anki` |
| 📓 | [Open Notebook](open-notebook/README.md) | questions across a set of papers | 2 GB | `notebook` |
| 🔐 | [Vaultwarden](vaultwarden/README.md) | your own password manager; backups first | 256 MB | `vault` |

## 3️⃣ Later: home and comfort

| | App | What it does for you | Limit | Address |
| :---: | --- | --- | ---: | --- |
| 🔔 | [ntfy](ntfy/README.md) | your own alert server; the guide uses the public one | 128 MB | `ntfy` |
| 📈 | [Uptime Kuma](uptime-kuma/README.md) | a history of outages; `homelab` already checks daily | 512 MB | `status` |
| 📁 | [Samba](samba/README.md) | family folders, some private | small | |
| 🖼️ | [Immich](immich/README.md) | phone photos | 7 GB | `photos` |
| 🎬 | [Jellyfin](jellyfin/README.md) | your films and lectures | 2 GB | `media` |

## 🧮 What fits on fedorabms

It has 8 GB, and about 5 GB were free with Dossier, Open WebUI and Caddy running. The limits above are **ceilings**, not normal use. The whole first group fits. From the second group, take Anki and Vaultwarden, plus **one** of Karakeep, Paperless-ngx or Open Notebook, and look at `free -h` for a few days before adding another.

## 🚫 Left out on purpose

- **Forgejo** (a private GitHub): your repositories are already on GitHub, where private ones are free. Its current version also couldn't be checked when this was written.
- **Overleaf:** see [Zotero and LaTeX](laptop-tools/README.md).

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
