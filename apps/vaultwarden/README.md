# 🔐 Vaultwarden

🏠 [README](../../README.md)

Your own password manager. It works with the official Bitwarden apps and browser extensions.

| | |
| --- | --- |
| Address | `https://vault.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 256 MB |
| Containers | [`vaultwarden.container`](quadlet/vaultwarden.container) |
| Web address file | [`vault.caddy`](vault.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Before you install**

> [!WARNING]
> Install this only after [backups](../../docs/14-backups.md) run **and** you have restored one. Losing this volume means losing your passwords.

**2. Install,** on the machine named above: `homelab install vaultwarden` ([what that does](../../docs/15-adding-an-app.md))

**3. First login**

Create your account, then close sign-ups. On the laptop, in the repository, change `SIGNUPS_ALLOWED=true` to `false` in `apps/vaultwarden/quadlet/vaultwarden.container`. Run `bash tools/deploy.sh`, then `homelab update vaultwarden` on fedorabms.

## 💡 Using it

- In the Bitwarden extension choose **Self-hosted** and enter the address above.
- Write the master password on paper and keep it somewhere safe. Nobody can reset it.
- Don't store the secrets of this server **only** here: if the server dies, you need them to rebuild it.

## 📚 Sources

- https://github.com/dani-garcia/vaultwarden/wiki

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
