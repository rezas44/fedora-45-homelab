<div align="center">

<img src="docs/assets/banner.svg" alt="Fedora 45 Homelab: local AI, research apps and simulation" width="100%">

# Fedora 45 Homelab

**Two old computers turned into a private AI server, a job and research toolbox, and a semiconductor simulation workstation.**

[![Fedora 45](https://img.shields.io/badge/Fedora-45-51A2DA?style=for-the-badge&logo=fedora&logoColor=white)](https://fedoraproject.org/)
[![Podman](https://img.shields.io/badge/Podman-rootless-892CA0?style=for-the-badge&logo=podman&logoColor=white)](https://podman.io/)
[![llama.cpp](https://img.shields.io/badge/llama.cpp-CUDA-76B900?style=for-the-badge&logo=nvidia&logoColor=white)](https://github.com/ggml-org/llama.cpp)

[![Code: MIT](https://img.shields.io/badge/code-MIT-yellow?style=flat-square)](LICENSE)
[![Docs: CC BY-SA 4.0](https://img.shields.io/badge/docs-CC_BY--SA_4.0-lightgrey?style=flat-square)](docs/LICENSE)
[![Written with Claude](https://img.shields.io/badge/written_with-Claude-D97757?style=flat-square&logo=claude&logoColor=white)](#-how-this-guide-was-made)

**[🚀 Start here](docs/00-overview.md)** · **[🎯 Setup plan](docs/18-setup-plan.md)** · **[🧰 Weekly routine](docs/16-maintenance.md)** · **[🧩 Apps](apps/README.md)** · **[🔬 Simulation](simulation/README.md)** · **[🤖 Prompts](prompts/README.md)** · **[🩺 Troubleshooting](docs/17-troubleshooting.md)**

</div>

---

## ✨ What you get

- 🧠 **Four AI models at home**, on a 6 GB graphics card: everyday work, research, science and writing
- 📮 **Dossier**, a job search app that writes tailored applications without sending your CV anywhere
- 💬 **Open WebUI**, a private chat website, and [13 more apps](apps/README.md) you can add one by one
- 🔬 **Simulation tools** for devices, materials, optics and chip design, with a clear answer on [which ones gain from the graphics card](simulation/README.md)
- 🧰 **Little upkeep:** one command a week, and a message on your phone when something breaks
- 🔒 **Closed by default:** HTTPS everywhere, keys only, every port limited to named devices

It is the sequel to [Fedora 45 KDE Setup](https://github.com/rezas44/fedora-45-kde-setup), which sets up the laptop.

## 🧱 How it is organised

Every part stands alone. Take what you need and leave the rest.

```text
fedora-45-homelab/
├── docs/          the guide, chapters 00 to 22
│   └── deferred/  planned, not built yet
├── machines/      the real configuration files, sorted by machine and path
│   ├── homeserver/
│   └── fedorabms/
├── apps/          one folder per app: containers, web address, first login
├── simulation/    one folder per tool, with tested examples
├── prompts/       fixed instructions for the AI assistants
├── ops/           the homelab command: check, install, update, back up, restore
└── tools/         for the laptop: deploy, weekly routine, checks
```

A file's path under `machines/` is its path on the machine: `machines/fedorabms/etc/…` belongs in `/etc/…`, and `home/` stands for your home folder.

## 🧭 Chapters

🟢 beginner · 🟡 intermediate · 🔴 advanced

| | Chapter | What it covers | Level |
| :---: | --- | --- | :---: |
| 🗺️ | [00 Overview](docs/00-overview.md) | the machines, addresses and rules | 🟢 |
| 💿 | [01 Install Fedora](docs/01-install.md) | verified download, clean install | 🟢 |
| 🔑 | [02 SSH](docs/02-ssh.md) | login with keys only | 🟢 |
| 🔥 | [03 Firewall](docs/03-firewall.md) | every port opened for named devices only | 🟡 |
| 🔄 | [04 Updates](docs/04-updates.md) | automatic security updates, no surprise reboots | 🟢 |
| 🎮 | [05 NVIDIA driver](docs/05-nvidia.md) | RPM Fusion driver, safe kernel updates | 🟡 |
| 🕹️ | [06 Gaming](docs/06-gaming.md) | Steam, optional | 🟢 |
| 💾 | [07 Model disk](docs/07-model-disk.md) | disk health test, four models | 🟡 |
| 🦭 | [08 Podman with GPU](docs/08-podman-gpu.md) | containers without root that use the card | 🔴 |
| 🧠 | [09 Model server](docs/09-llama-server.md) | llama.cpp, four models, one at a time | 🔴 |
| 📮 | [10 Dossier](docs/10-dossier.md) | job search app with its own database | 🔴 |
| 💬 | [11 Open WebUI](docs/11-open-webui.md) | private chat website | 🟡 |
| 🔒 | [12 HTTPS with Caddy](docs/12-caddy.md) | one address per app, with a padlock | 🔴 |
| 🤖 | [13 AI assistants](docs/13-ai-assistants.md) | four assistants with fixed instructions | 🟢 |
| 🛟 | [14 Backups](docs/14-backups.md) | nightly backup, tested restore | 🟡 |
| 🧩 | [15 Adding an app](docs/15-adding-an-app.md) | one command per app | 🟢 |
| 🧰 | [16 Maintenance](docs/16-maintenance.md) | one command a week, alerts on the phone | 🟢 |
| 🩺 | [17 Troubleshooting](docs/17-troubleshooting.md) | five questions that find the fault | 🟡 |
| 🎯 | [18 Setup plan](docs/18-setup-plan.md) | what to do first, and when to stop | 🟢 |
| 👤 | [19 Fill in Dossier](docs/19-dossier-profile.md) | import, profiles, job search, the agent | 🟢 |
| 🎛️ | [20 Finish Open WebUI](docs/20-open-webui-setup.md) | settings that suit small models | 🟢 |
| 🆘 | [21 Emergencies](docs/21-emergencies.md) | dead server, lost laptop, power cut | 🟡 |
| 🌱 | [22 Improving safely](docs/22-improving.md) | change one thing, keep a way back | 🟢 |

**Not built yet:** [🌍 remote access](docs/deferred/remote-access.md) · [☁️ cloud models](docs/deferred/cloud-models.md) · [🛡️ Secure Boot](docs/deferred/secure-boot.md) · [📸 snapshots](docs/deferred/snapshots.md)

**For editors:** [⬆️ put it on GitHub](docs/publishing.md)

## 🚀 How to use it

1. Read [the overview](docs/00-overview.md). Change the addresses and the user name if yours differ.
2. Go through the chapters in order. Each one ends with a check. Don't go on until it passes.
3. Then follow [the setup plan](docs/18-setup-plan.md). It says what to add, in which order, and when to stop.
4. From then on: [one command a week](docs/16-maintenance.md).

## 📏 Conventions

**Which machine?** Every command block has one above it:

| | Machine | Shell |
| :---: | --- | --- |
| 🖥️ | **homeserver**, the desktop with the graphics card | bash |
| 🗄️ | **fedorabms**, the always-on server | bash |
| 💻 | **X1C**, the laptop | fish |

**How sure is it?**

| Tag | Meaning |
| --- | --- |
| **[✅ ran here]** | These steps were done on these machines while the setup was built. |
| **[🧪 tested]** | Run in a test environment, not yet on these machines. |
| **[📖 docs-verified]** | Written from the project's documentation or source code. Not run yet. |

A chapter without a tag on a block describes routine checks. Where this guide installs files from `machines/`, the originals were created by hand with an editor.

## 🔐 Secrets

There are none in this repository, and none belong here. Every key is generated on the machine that uses it, stored with `podman secret`, and saved in a password manager. `bash tools/check-secrets.sh` looks for mistakes, and a Git hook runs it before each commit.

## 🤖 How this guide was made

Built step by step by [rezas44](https://github.com/rezas44) with [Claude](https://claude.com), Anthropic's AI assistant. Claude researched and wrote the steps. The author made the decisions, ran the core setup on his own machines and reported the results; the fixes from that work are in the text. The tags above show which parts are still untested.

> [!IMPORTANT]
> AI-assisted writing can be wrong, and software changes. If a step fails, please [open an issue](https://github.com/rezas44/fedora-45-homelab/issues).

## 📜 License

- **Documentation** (`*.md` and everything in `docs/`): [CC BY-SA 4.0](docs/LICENSE)
- **Code and configuration files:** [MIT](LICENSE)

Copyright (c) 2026 rezas44

---

<div align="center">

[⬆ Back to top](#fedora-45-homelab)

</div>
