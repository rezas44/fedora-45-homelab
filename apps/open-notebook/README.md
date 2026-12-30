# 📓 Open Notebook

🏠 [README](../../README.md)

Ask questions across a set of papers, similar to NotebookLM, with your own models.

| | |
| --- | --- |
| Address | `https://notebook.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 1.5 GB + 512 MB |
| Containers | [`open-notebook-db.container`](quadlet/open-notebook-db.container) · [`open-notebook.container`](quadlet/open-notebook.container) |
| Web address file | [`notebook.caddy`](notebook.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Before you install**

Choose a password for the website. The other secrets are made for you.

```bash
read -rsp 'New website password: ' PW && printf '%s' "$PW" | podman secret create open-notebook-password - && unset PW
```

**2. Install,** on the machine named above: `homelab install open-notebook` ([what that does](../../docs/15-adding-an-app.md))

**3. First login**

Sign in with that password. Then Settings → add a provider of the type **OpenAI Compatible**:

- address `http://192.168.0.200:8080/v1`
- key: the model server's key
- language model `researcher` or `scientist`

It also needs an **embedding model** to search inside documents. The model server doesn't offer one yet, so start with short papers used as a whole.

## 💡 Using it

- One notebook per question, for example "Defects in wide-bandgap perovskites".
- The local models read up to 32,000 tokens, roughly one or two papers at a time.
- Open WebUI's Knowledge feature does part of the same job without extra memory. Try that first.
- This app has no fixed version tag upstream (`v1-latest`). To get a newer one: `homelab backup`, then `podman pull docker.io/lfnovo/open_notebook:v1-latest`, then restart it.

## 📚 Sources

- https://github.com/lfnovo/open-notebook

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
