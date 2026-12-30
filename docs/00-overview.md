# 🗺️ 00 Overview

🏠 [README](../README.md) · [💿 01 Install Fedora](01-install.md) ➡️

## 🎯 What

Three computers, one job each. The desktop runs the AI models, the always-on server runs the apps, and the laptop is where you sit.

```mermaid
flowchart LR
    X["💻 Laptop (X1C)<br/>browser"] -->|HTTPS 443| C
    subgraph F["🗄️ fedorabms · 192.168.0.203 · always on"]
        C["Caddy"] --> D["Dossier"]
        C --> O["Open WebUI"]
        C --> A["other apps"]
        D --> P[("PostgreSQL")]
        O --> S["SearXNG"]
    end
    subgraph H["🖥️ homeserver · 192.168.0.200 · PC and GPU"]
        L["llama-server<br/>one model at a time"] --> G["GTX 1660 SUPER"]
        J["simlab<br/>DEVSIM, Meep"]
    end
    D -->|8080 + key| L
    O -->|8080 + key| L
    X -.->|SSH| F
    X -.->|SSH tunnel| J
```

## 💻 The machines

| | Name used here | Role | Hardware | System | Shell |
| :---: | --- | --- | --- | --- | --- |
| 🖥️ | **homeserver** (hostname `Fortress-Domina`) | Desktop PC, games, AI models, simulation | Ryzen 5 3600, GTX 1660 SUPER 6 GB, 16 GB RAM, 256 GB NVMe, 2× 1 TB HDD | Fedora 45 KDE | bash |
| 🗄️ | **fedorabms** | Always-on apps | HP laptop, i5-1135G7, 8 GB RAM, 128 GB NVMe | Fedora 45 Server | bash |
| 💻 | **X1C** | The computer you work on | ThinkPad X1 Carbon Gen 8 | Fedora 45 KDE | fish |

The laptop has [its own guide](https://github.com/rezas44/fedora-45-kde-setup).

## 🌐 Addresses

| Address | Device |
| --- | --- |
| `192.168.0.200` | homeserver, network card `enp5s0` |
| `192.168.0.201`, `192.168.0.202` | X1C (one address per Wi-Fi band) |
| `192.168.0.203` | fedorabms |
| `*.home.arpa` | the web apps, all on fedorabms (`home.arpa` is the name reserved for home networks) |

The router gives each device a fixed address (a DHCP reservation). Without that, the firewall rules in chapter 03 stop matching.

> [!IMPORTANT]
> **Different addresses or user name?** Change them in your copy before you start. On the laptop, in the repository folder:
>
> ```fish
> grep -rlE '192\.168\.0\.|reza' machines apps docs simulation backup
> ```
>
> lists every file that contains one.

## 💡 The rules behind it

- **Closed by default.** Each open port names the addresses that may use it.
- **Apps live in containers without root rights** (rootless Podman), started by systemd through Quadlet files.
- **Exact versions.** Images are pinned to a version tag, and updated by hand, on purpose. The few exceptions are marked in their files.
- **Secrets never sit in a file.** They live in `podman secret` and in your password manager.
- **Private data stays home.** Your CV only ever goes to the model on your own desktop.
- **No `curl | bash`, no COPR.** Only Fedora, RPM Fusion, NVIDIA's container repository and official images.

## 📥 Getting the files onto the servers

Clone the repository on the laptop, then copy it to both servers. Every later chapter expects it in `~/fedora-45-homelab` there.

💻 **X1C**

```fish
git clone git@github.com:rezas44/fedora-45-homelab.git ~/Projects/fedora-45-homelab
cd ~/Projects/fedora-45-homelab
bash tools/deploy.sh
```

`deploy.sh` checks the files, copies them to both servers and installs the [`homelab`](../ops/homelab) command there. It changes no app. Run it again whenever you change a file here. It needs SSH ([chapter 02](02-ssh.md)) and `rsync` on all three machines (`sudo dnf install rsync`).

## 🔎 Already running this setup?

Compare before you copy anything over a working file. No output means they are the same.

🗄️ **fedorabms**

```bash
diff -r ~/fedora-45-homelab/machines/fedorabms/home/.config/containers/systemd ~/.config/containers/systemd
```

🖥️ **homeserver**

```bash
diff -r ~/fedora-45-homelab/machines/homeserver/home/.config/containers/systemd ~/.config/containers/systemd
```

🏠 [README](../README.md) · [💿 01 Install Fedora](01-install.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
