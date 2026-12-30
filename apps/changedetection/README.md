# 👀 changedetection.io

🏠 [README](../../README.md)

Watches web pages and tells you when they change: scholarship calls, a professor's "open positions" page, a job board.

| | |
| --- | --- |
| Address | `https://watch.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 512 MB |
| Containers | [`changedetection.container`](quadlet/changedetection.container) |
| Web address file | [`watch.caddy`](watch.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Install,** on the machine named above: `homelab install changedetection` ([what that does](../../docs/15-adding-an-app.md))

**2. First login**

It has no login at first. Set one at once: **Settings → General → Password**.

## 💡 Using it

- Add a page, then use **Visual filter** or a CSS selector to watch only the part that matters. Otherwise every new banner alerts you.
- Check twice a day (Settings → General). Deadlines don't move by the minute, and frequent checks get you blocked.
- **Alerts on your phone:** make a long random name with `openssl rand -hex 16`, subscribe to it in the ntfy app, and enter `ntfy://homelab-<THAT NAME>` under Settings → Notifications (subscribe to `homelab-<THAT NAME>` as well). The message names the page that changed. With [your own ntfy](../ntfy/README.md) the address is `ntfy://<TOKEN>@ntfy/watch`.
- Pages built entirely with JavaScript stay empty: they need the project's separate browser container, about 1 GB more. Try the page's RSS feed first.

Good first pages: your target scholarships, the "vacancies" pages of three to five labs, and the career pages of the companies you want.

Some sites refuse programs, among them EURAXESS, FindAPhD and Academic Positions. Use their own e-mail alerts, and don't try to get around the block.

## 📚 Sources

- https://github.com/dgtlmoon/changedetection.io/wiki

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
