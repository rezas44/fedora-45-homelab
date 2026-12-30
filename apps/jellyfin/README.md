# 🎬 Jellyfin

🏠 [README](../../README.md)

Streams your own films, lectures and music to a browser. Lowest priority.

| | |
| --- | --- |
| Address | `https://media.home.arpa` |
| Runs on | 🖥️ homeserver (Caddy stays on fedorabms) |
| Memory limit | 2 GB |
| Containers | [`jellyfin.container`](quadlet/jellyfin.container) |
| Web address file | [`media.caddy`](media.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Before you install**

🖥️ **homeserver**, with a disk mounted at `/srv/share`:

```bash
sudo mkdir -p /srv/share/media
sudo chown "$USER:$USER" /srv/share/media
```

**2. Install,** on the machine named above: `homelab install jellyfin` ([what that does](../../docs/15-adding-an-app.md))

**3. First login**

First, on fedorabms, `homelab site jellyfin` sets up its web address. A setup assistant opens on the first visit. Add `/media` as a library.

## 💡 Using it

- Its firewall rule is for port **8096**: "Apps on the desktop" in chapter 15.
- The graphics card can convert video: Dashboard → Playback → NVIDIA NVENC. It shares the card with the AI models.
- The tag `12.4` follows the project's release number. If the download says "manifest unknown", look up the current tag on Docker Hub.

## 📚 Sources

- https://jellyfin.org/docs/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
