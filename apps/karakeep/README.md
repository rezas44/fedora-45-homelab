# 📚 Karakeep

🏠 [README](../../README.md)

Saves pages, papers and calls for applications with a full copy, so they are still there after the website deletes them. The local model adds tags.

| | |
| --- | --- |
| Address | `https://keep.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 1 GB + 768 MB + 512 MB |
| Containers | [`karakeep-chrome.container`](quadlet/karakeep-chrome.container) · [`karakeep-search.container`](quadlet/karakeep-search.container) · [`karakeep.container`](quadlet/karakeep.container) |
| Web address file | [`keep.caddy`](keep.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Before you install**

Its own secrets are made for you. It also uses `llama-api-key`, which exists since [chapter 10](../../docs/10-dossier.md).

**2. Install,** on the machine named above: `homelab install karakeep` ([what that does](../../docs/15-adding-an-app.md))

**3. First login**

Create your account on the website. Then close sign-ups. On the laptop, in the repository, add this line under `[Container]` in `apps/karakeep/quadlet/karakeep.container`:

```ini
Environment=DISABLE_SIGNUPS=true
```

Run `bash tools/deploy.sh`, then `homelab update karakeep` on fedorabms.

## 💡 Using it

- Install the Karakeep browser extension and point it at the address above.
- Tags need the desktop to be on. Tagging loads the `generalist` model and pushes out another one, so don't import hundreds of links while you use a different assistant.

## 📚 Sources

- https://docs.karakeep.app/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
