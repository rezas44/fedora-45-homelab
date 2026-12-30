# 📰 FreshRSS

🏠 [README](../../README.md)

One reading list for new papers, scholarship news and job feeds, sorted by topic instead of by an algorithm.

| | |
| --- | --- |
| Address | `https://feeds.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 384 MB |
| Containers | [`freshrss.container`](quadlet/freshrss.container) |
| Web address file | [`feeds.caddy`](feeds.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Install,** on the machine named above: `homelab install freshrss` ([what that does](../../docs/15-adding-an-app.md))

**2. First login**

The first visit opens a short installer. Choose **SQLite**, then create your user.

## 💡 Using it

Feeds to start with (**Subscription management → Add a feed**):

| Topic | Feed |
| --- | --- |
| arXiv, materials science | `https://rss.arxiv.org/rss/cond-mat.mtrl-sci` |
| arXiv, applied physics | `https://rss.arxiv.org/rss/physics.app-ph` |
| arXiv, AI for hardware | `https://rss.arxiv.org/rss/cs.AR` |

- Many journals and job boards offer a feed: look for the RSS symbol, or add `/feed` or `/rss` to the address.
- Set a filter so that titles with "perovskite" or "drift-diffusion" are marked as favourites.
- Phone apps can sync through its API later: Settings → Authentication → Allow API access.

## 📚 Sources

- https://freshrss.github.io/FreshRSS/
- https://info.arxiv.org/help/rss.html

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
