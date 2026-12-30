# 🛟 14 Backups

🏠 [README](../README.md) · ⬅️ [🤖 13 AI assistants](13-ai-assistants.md) · [🧩 15 Adding an app](15-adding-an-app.md) ➡️

## 🎯 What

Every night a full copy on the server, every week a copy on the laptop, every month an encrypted one on a USB stick.

## 💡 Why

The apps can be installed again from this repository in an evening. Your applications, chats and documents can't.

> **[🧪 tested]** The backup and restore commands passed a test run with real Podman volumes, and Dossier's database restore with a real PostgreSQL 18. They have not yet run on these servers, so do steps 2 and 5 by hand once.

## 🔧 Steps

### 1. Install the tool and the timer

💻 **X1C**: copy the repository over. This also installs the `homelab` command on both servers.

```fish
cd ~/Projects/fedora-45-homelab
bash tools/deploy.sh
```

🗄️ **fedorabms**

```bash
mkdir -p ~/.config/systemd/user
cp ~/fedora-45-homelab/ops/homelab-backup.service ~/fedora-45-homelab/ops/homelab-backup.timer ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now homelab-backup.timer
```

Did you already set up the older script `homelab-backup`? The new timer replaces it. Remove the old file with `rm ~/.local/bin/homelab-backup`.

### 2. First backup

```bash
homelab backup
```

The last line starts with `Done:`. Each app is off for a few seconds while its files are copied. It is started again even if something fails. The timer repeats this every night at 04:00 and keeps 14 days.

### 3. On the laptop, weekly

The [weekly command](16-maintenance.md) copies the server's backups to the laptop. Nothing to set up for that.

**The other way round** needs one list: folders on the laptop that exist nowhere else, such as notes, scans, certificates and simulation results.

💻 **X1C**

```fish
mkdir -p ~/.config/homelab
micro ~/.config/homelab/laptop-folders
```

One folder per line, starting from your home folder, without `~/`. For example:

```text
Documents
Projects/working
```

From then on, the weekly command also packs these folders and stores them on fedorabms in `~/laptop-backups`. It keeps the newest four. Leave out big downloads, and folders with passwords or keys: these copies are not encrypted.

To look into the newest one, and to get a folder back into a separate place:

```fish
ssh fedorabms 'ls -lh ~/laptop-backups'
mkdir -p ~/restored
ssh fedorabms 'cat "$(ls ~/laptop-backups/laptop-*.tar.gz | tail -n 1)"' | tar -xzf - -C ~/restored
```

### 4. On a USB stick, monthly

Two copies in one house don't help against fire or theft. Keep the stick somewhere else, for example with family.

💻 **X1C.** Replace `USB` with the stick's name. It asks for a password: use a long one, and write it on your [recovery sheet](21-emergencies.md).

```fish
set newest (ls -d ~/Backups/fedorabms/20* | tail -n 1)
tar -C ~/Backups/fedorabms -cf - (basename $newest) | gpg --symmetric --cipher-algo AES256 -o /run/media/$USER/USB/homelab-(basename $newest).tar.gpg
```

To open it again:

```fish
gpg --decrypt /run/media/$USER/USB/homelab-2026-12-30_040000.tar.gpg | tar -xf -
```

> [!CAUTION]
> The backups hold your CV, your chats and Caddy's private key. Never put an unencrypted copy into a cloud folder or a Git repository.

### 5. Practise a restore

A backup counts once you have used it. Do this now, and twice a year. In Open WebUI, start a chat called "test". Then:

🗄️ **fedorabms**

```bash
homelab restore open-webui
```

The chat "test" is gone and everything older is there. The tool saved the state from before the restore and printed its folder. To get the chat back, name that folder:

```bash
ls -d ~/backups/before-restore-open-webui-*
homelab restore open-webui ~/backups/before-restore-open-webui-2026-12-30_101500
```

## ⏪ Restore

| You want | Command |
| --- | --- |
| the newest backup of one app | `homelab restore dossier` |
| an older one | `ls ~/backups`, then `homelab restore dossier ~/backups/2026-12-28_040000` |
| to undo a restore | the same, with the `before-restore-…` folder |

It checks the backup for damage, saves the current state, and asks before it replaces anything.

> [!WARNING]
> **Don't use `podman volume import` by hand on a volume that has data.** It leaves newer files lying between the old ones, which can damage a database. The tool starts with an empty volume.

## 🧾 What is not in it

- **Podman secrets.** They belong in your password manager: [chapter 21](21-emergencies.md) has the list.
- **Model files.** Download them again.
- **Samba and Immich photos** on the desktop. They need their own second copy.

## 📚 Sources

- podman volume import: https://docs.podman.io/en/latest/markdown/podman-volume-import.1.html
- pg_restore: https://www.postgresql.org/docs/current/app-pgrestore.html

🏠 [README](../README.md) · ⬅️ [🤖 13 AI assistants](13-ai-assistants.md) · [🧩 15 Adding an app](15-adding-an-app.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
