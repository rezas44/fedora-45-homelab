# 🆘 21 Emergencies

🏠 [README](../README.md) · ⬅️ [🎛️ 20 Finish Open WebUI](20-open-webui-setup.md) · [🌱 22 Improving safely](22-improving.md) ➡️

## 🎯 What

What to prepare now, and what to do when something is gone. Read the first part today, and the rest when you need it.

## 🧾 Prepare: the recovery sheet

One sheet of **paper**, in a safe place. It has to work when no computer does.

```text
Password manager:  which one, and its master password (or where that is)
GitHub:            user name, recovery codes: where
Encrypted USB:     where the stick is, and its password
Router:            address, login: where
Servers:           homeserver 192.168.0.200, fedorabms 192.168.0.203, user reza, password: where
Guide:             github.com/rezas44/fedora-45-homelab
```

## 🔑 Prepare: the secrets

🗄️ **fedorabms.** Print one secret at a time and copy it into your password manager. Never into a chat.

```bash
podman secret ls
podman secret inspect --showsecret --format '{{.SecretData}}' dossier-secret
```

| Secret | If it is lost |
| --- | --- |
| `dossier-secret` | **Save it.** Without it Dossier can't read the keys it stored; you enter them again |
| `dossier-db-password` and `dossier-db-url` | **Save them.** They must match the database |
| `open-notebook-key` | **Save it.** Same as Dossier's |
| `webui-secret-key` | you log in again; saved connections may need their key again |
| `karakeep-auth`, `paperless-secret` | you log in again |
| `llama-api-key`, `searxng-secret`, `karakeep-search-key`, `jupyter-token` | make a new one, nothing is lost |

Your Dossier password and the ntfy names go in there too.

## 💻 Prepare: a second way in

Only the laptop has the SSH keys. Put copies of the two private keys into your password manager as attachments, or keep them on the **encrypted** USB stick. And protect the keys on the laptop with a password, above all if its disk isn't encrypted:

💻 **X1C**

```fish
ssh-keygen -p -f ~/.ssh/id_ed25519_homeserver
ssh-keygen -p -f ~/.ssh/id_ed25519_fedorabms
```

KDE's wallet can remember it, so you type it once.

---

## ⚡ After a power cut

1. Switch the servers on. In the BIOS of the desktop, "Restore on AC/Power Loss" does this by itself.
2. An old laptop with an empty battery forgets the time. HTTPS then fails everywhere. On fedorabms:

```bash
timedatectl
```

If it doesn't say `System clock synchronized: yes` after a few minutes:

```bash
sudo systemctl restart chronyd
sudo chronyc makestep
```

3. `homelab` on both servers.

**Prevent it:** a small UPS for fedorabms and the router, or at least a new clock battery (a few dollars; look up the type for your model).

## 🗄️ fedorabms is dead

Your data is on the laptop, at most a week old. You need any 64-bit PC with 8 GB.

1. Install Fedora Server: [chapter 01](01-install.md). Give it the address `192.168.0.203` in the router.
2. [Chapters 02](02-ssh.md) to [04](04-updates.md): SSH, firewall, updates. Then `sudo loginctl enable-linger "$USER"`.
3. 💻 `bash tools/deploy.sh fedorabms`
4. 💻 `rsync -a ~/Backups/fedorabms/ fedorabms:backups/`
5. Bring the **old** secrets back from your password manager, before you install anything. For each of `dossier-secret`, `dossier-db-password`, `dossier-db-url`, `webui-secret-key` and `open-notebook-key`:

```bash
read -rsp 'Paste the secret: ' S && printf '%s' "$S" | podman secret create dossier-secret - && unset S
```

6. `dossier-password-hash` and `llama-api-key`: [chapter 10](10-dossier.md), step 2.
7. Caddy: [chapter 12](12-caddy.md), steps 1 and 2. Then `homelab restore caddy`. It brings the old certificate authority back, so your browsers go on trusting it.
8. Each app, for example:

```bash
homelab install dossier
homelab restore dossier
```

## 🖥️ homeserver is dead

Nothing is lost except time: it holds models and simulations. Dossier and Open WebUI go on working without AI. Rebuild it with chapters 01 to 09, and download the models again. Back up `~/simulation` yourself; Git is the best place for your scripts.

## 💾 A disk reports errors

The check says `disk health`. Then, at once:

1. `homelab backup`, and copy it to the laptop with `bash tools/weekly.sh`
2. Look at the disk: `sudo smartctl -a /dev/sda`
3. The model disk may die in peace: buy a new one and download the models. For the system disk, buy a new one **now**.

## 💻 The laptop is lost or stolen

1. From another computer, change the passwords of your mail, GitHub and password manager. On GitHub, delete the laptop's SSH key.
2. At each server's own keyboard, delete the laptop's line from `~/.ssh/authorized_keys`.
3. Log out everywhere: `openssl rand -hex 32 | tr -d '\n' | podman secret create --replace webui-secret-key -`, then restart Open WebUI. Change the Dossier password ([chapter 10](10-dossier.md), `hash-password`, then `podman secret create --replace dossier-password-hash -`).
4. The new laptop: [its guide](https://github.com/rezas44/fedora-45-kde-setup), then [chapter 02](02-ssh.md).

## 🔓 A secret got out

It was in a chat, a screenshot or a commit. Deleting it doesn't help.

- **The model server's key:** [chapter 16](16-maintenance.md), last section
- **A web service's key:** delete it at that service, make a new one, enter it again
- **The alert name:** make a new one, [chapter 16](16-maintenance.md)
- **`dossier-secret`:** change it only with a fresh export from Dossier (Settings → Data and backups) at hand. The keys saved in Dossier must be entered again afterwards

## 🔒 Locked out

| | Way back in |
| --- | --- |
| SSH refuses the key | the server's own keyboard and screen; check `~/.ssh/authorized_keys` |
| The firewall shut you out | at its keyboard: the rules in [chapter 03](03-firewall.md) |
| Dossier password forgotten | a new hash: [chapter 10](10-dossier.md) with `podman secret create --replace`, then restart |
| Open WebUI password forgotten | its [documentation](https://docs.openwebui.com/) has a page on resetting the admin password |
| It doesn't boot after an update | choose the older kernel in the boot menu |

🏠 [README](../README.md) · ⬅️ [🎛️ 20 Finish Open WebUI](20-open-webui-setup.md) · [🌱 22 Improving safely](22-improving.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
