# 📈 Uptime Kuma

🏠 [README](../../README.md)

Checks every app once a minute and alerts you when one goes down.

| | |
| --- | --- |
| Address | `https://status.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 512 MB |
| Containers | [`uptime-kuma.container`](quadlet/uptime-kuma.container) |
| Web address file | [`status.caddy`](status.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Install,** on the machine named above: `homelab install uptime-kuma` ([what that does](../../docs/15-adding-an-app.md))

**2. First login**

Create the administrator on the first visit.

## 💡 Using it

Add monitors of the type HTTP(s) with the internal addresses, for example:

- `http://dossier:3000/api/health`
- `http://open-webui:8080/health`
- `http://192.168.0.200:8080/health` (the model server; expect it to be down when the desktop is off)

Send alerts through [ntfy](../ntfy/README.md): Settings → Notifications → ntfy, server `http://ntfy`.

## 📚 Sources

- https://github.com/louislam/uptime-kuma/wiki

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
