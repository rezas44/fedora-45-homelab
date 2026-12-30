# 🖼️ Immich

🏠 [README](../../README.md)

Photo backup from your phone, with search and albums. Lowest priority: it needs a lot of memory and your most careful backups.

| | |
| --- | --- |
| Address | `https://photos.home.arpa` |
| Runs on | 🖥️ homeserver (Caddy stays on fedorabms) |
| Memory limit | 3 GB + 3 GB + 1 GB + 128 MB |
| Containers | [`immich-db.container`](quadlet/immich-db.container) · [`immich-machine-learning.container`](quadlet/immich-machine-learning.container) · [`immich-valkey.container`](quadlet/immich-valkey.container) · [`immich.container`](quadlet/immich.container) |
| Web address file | [`photos.caddy`](photos.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Before you install**

> [!CAUTION]
> The spare hard disks here are old and have had errors. **Never let Immich hold the only copy of a photo.**

Everything below on 🖥️ **homeserver**. It expects a disk mounted at `/srv/share` (as in [chapter 07](../../docs/07-model-disk.md), with another label and folder).

```bash
sudo mkdir -p /srv/share/photos
sudo chown "$USER:$USER" /srv/share/photos
```

**2. Install,** on the machine named above: `homelab install immich` ([what that does](../../docs/15-adding-an-app.md))

**3. First login**

Create the administrator on the first visit. Then, on fedorabms, `homelab site immich` sets up its web address.

## 💡 Using it

- Its firewall rule is for port **2283**: "Apps on the desktop" in chapter 15.
- Back up two things together: `/srv/share/photos` and the volume `immich-db`.
- Phones need [remote access](../../docs/deferred/remote-access.md) first.

## 📚 Sources

- https://docs.immich.app/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
