# 🧠 Anki sync server

🏠 [README](../../README.md)

Syncs [Anki](https://apps.ankiweb.net/) flashcards between your devices. Useful for IELTS speaking phrases, device physics and interview questions.

| | |
| --- | --- |
| Address | `https://anki.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 256 MB |
| Containers | [`anki-sync.container`](quadlet/anki-sync.container) |
| Web address file | [`anki.caddy`](anki.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Before you install**

There is no ready image, so build one from Anki's own source. It takes several minutes: **[📖 docs-verified]**

```bash
podman build -t localhost/anki-sync:26.11 --build-arg ANKI_VERSION=26.11 'https://github.com/ankitects/anki.git#26.11:docs/syncserver'
```

Choose a password for syncing:

```bash
read -rsp 'New sync password: ' PW && printf 'reza:%s' "$PW" | podman secret create anki-sync-user - && unset PW
```

**2. Install,** on the machine named above: `homelab install anki-sync` ([what that does](../../docs/15-adding-an-app.md))

**3. First login**

There is no website. In Anki: Tools → Preferences → Syncing → Self-hosted sync server: `https://anki.home.arpa/`. Then press **Sync** and enter `reza` and the password.

## 💡 Using it

- Install Anki on the laptop from Fedora: `sudo dnf install anki`. Its version should not be newer than the server by much; rebuild the image when you update.
- Make cards from your own mistakes. Ten good cards a day beat a downloaded deck of 5,000.

## 📚 Sources

- https://docs.ankiweb.net/sync-server.html
- https://github.com/ankitects/anki/tree/main/docs/syncserver

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
