# 🔎 SearXNG

🏠 [README](../../README.md)

Private web search. It asks many search engines for you and passes on no profile. **Install this first:** it gives the Researcher assistant its access to the web.

| | |
| --- | --- |
| Address | `https://search.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 512 MB |
| Containers | [`searxng.container`](quadlet/searxng.container) |
| Web address file | [`search.caddy`](search.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Before you install**

Nothing: the secret and the settings are put in place for you. [`settings.yml`](config/settings.yml) switches on the JSON answers Open WebUI needs, plus Crossref and OpenAlex for papers.

**2. Install,** on the machine named above: `homelab install searxng` ([what that does](../../docs/15-adding-an-app.md))

**3. First login**

There is no login. The firewall decides who can reach it. Check both forms:

```bash
podman exec open-webui curl -s 'http://searxng:8080/search?q=perovskite&format=json' | head -c 300
```

Expect text that starts with `{"query": "perovskite"`. Then connect Open WebUI: [chapter 13](../../docs/13-ai-assistants.md), step 3.

## 💡 Using it

- As your browser's search engine: open the address, then add it through the browser's search settings.
- `!arx perovskite tandem` searches arXiv only, `!gos` Google Scholar. The full list is under Preferences → Engines.
- Engines sometimes block a server for a while ("too many requests"). The others keep working. That is also why the Researcher is limited to one search at a time.

## 📚 Sources

- https://docs.searxng.org/
- https://docs.openwebui.com/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
