# 🔔 ntfy

🏠 [README](../../README.md)

Your own server for short alerts. **You can wait with this one:** [the alerts of this guide](../../docs/16-maintenance.md) use the public ntfy.sh, which reaches your phone everywhere and works even when your server is down. Install this once [remote access](../../docs/deferred/remote-access.md) works and you want the messages to stay at home.

| | |
| --- | --- |
| Address | `https://ntfy.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 128 MB |
| Containers | [`ntfy.container`](quadlet/ntfy.container) |
| Web address file | [`ntfy.caddy`](ntfy.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Before you install**

Nothing: the settings are put in place for you. [`server.yml`](config/server.yml) refuses everyone without an account.

**2. Install,** on the machine named above: `homelab install ntfy` ([what that does](../../docs/15-adding-an-app.md))

**3. First login**

Create your account and a token for the apps:

```bash
podman exec -it ntfy ntfy user add --role=admin reza
podman exec ntfy ntfy token add reza
```

Save the token (it starts with `tk_`) in your password manager. Then sign in on the website and subscribe to the topics `watch` and `dossier`.

Test:

```bash
read -rsp 'Paste the token: ' TOKEN
podman exec ntfy ntfy publish --token "$TOKEN" watch "It works"
unset TOKEN
```

## 💡 Using it

- **Dossier:** Settings → Notifications → add ntfy. Server `http://ntfy`, topic `dossier`, and the token.
- **Your phone** can't reach the server yet: see "Phones" in [chapter 15](../../docs/15-adding-an-app.md). Keep the website open in a pinned tab until then.

## 📚 Sources

- https://docs.ntfy.sh/config/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
