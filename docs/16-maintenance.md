# 🧰 16 Maintenance

🏠 [README](../README.md) · ⬅️ [🧩 15 Adding an app](15-adding-an-app.md) · [🩺 17 Troubleshooting](17-troubleshooting.md) ➡️

## 🎯 What

The setup looks after itself and calls you when it needs you. You spend five minutes a week, half an hour a month.

## 💡 Why

Looking after a server is only a hobby if you want it to be. So the work is split:

| Who | What | When |
| --- | --- | --- |
| 🤖 the servers | security updates, backups, a health check | every night and morning |
| 📱 your phone | a message if a check fails, and one "All well" every Sunday | only then |
| 🧑 you | one command | weekly |
| 🧑 you | updates and a reboot | monthly |

**No message during the week means everything is fine.** If the Sunday message doesn't come either, look: then the alarm itself is broken.

## 🔔 Set up the alerts (once)

Messages go through the free public service [ntfy.sh](https://ntfy.sh), not through your own ntfy. Your own can't tell you that your own server is down. Each message holds only the server's name and the names of failed checks, for example `fedorabms: 1 to fix: backup`.

On **both servers**. The long random name works like a password, so don't share it. **[🧪 tested]**, except for the sending

```bash
mkdir -p ~/.config/homelab ~/.config/systemd/user
(umask 077; printf 'https://ntfy.sh/homelab-%s' "$(openssl rand -hex 16)" > ~/.config/homelab/alert-url)
cp ~/fedora-45-homelab/ops/homelab-check.service ~/fedora-45-homelab/ops/homelab-check.timer ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now homelab-check.timer
cat ~/.config/homelab/alert-url
```

📱 Install the **ntfy** app, press **+**, and enter the part after `ntfy.sh/`, once for each server. Then test:

```bash
homelab alert test
```

Your phone shows "All well" or "Needs a look".

## 🗓️ Weekly: one command

💻 **X1C**

```fish
cd ~/Projects/fedora-45-homelab
bash tools/weekly.sh
```

It copies the backups to the laptop, stores [your laptop folders](14-backups.md) on the server, checks both servers and lists apps with a new version. It changes nothing else.

| It says | You do |
| --- | --- |
| `OK`, `note` | nothing |
| `FIX` | what the line says; [chapter 17](17-troubleshooting.md) if that isn't enough |
| `NEW` | nothing now; it waits for the monthly half hour, unless the release notes mention security |

## 📅 Monthly: half an hour

Pick a fixed day, for example the first Saturday. Not before a deadline.

**1. The system.** 🗄️ first, then 🖥️:

```bash
homelab backup
sudo dnf upgrade --refresh
```

🖥️ on homeserver also `sudo gpu-kernel-check`, and wait for its `OK`. Then:

```bash
sudo systemctl reboot
```

After two minutes: `homelab`. Everything must have started by itself.

**2. The apps** that `weekly.sh` marked `NEW`, one at a time:

1. Open the link it prints. Read the notes of each version you skip. Look for "breaking", "migration" and "security".
2. 💻 Change the version in the `Image=` line in the repository, then `bash tools/deploy.sh`.
3. 🗄️ `homelab update dossier`
4. Open the app and use it for a minute.
5. 💻 `git commit -am "Dossier 1.17.0"` and `git push`

> [!IMPORTANT]
> Containers don't get security fixes by themselves. This monthly step is where they come from, so don't skip it for longer than two months.

**3. The USB copy:** [chapter 14](14-backups.md), step 4.

### Versions the tool can't look up

| | Where to look | Rule |
| --- | --- | --- |
| SearXNG | tags on [Docker Hub](https://hub.docker.com/r/searxng/searxng/tags) | every two or three months, or when searches fail: engines change |
| llama.cpp | [releases](https://github.com/ggml-org/llama.cpp/releases); use `server-cuda-b…` | only for a new model or a security fix |
| PostgreSQL | the second number may go up (18.7 → 18.8) | the first number needs a migration; the tool refuses it |
| Meilisearch | follows Karakeep's own compose file | the tool refuses it too; Karakeep's notes say how |

## 🔁 Twice a year

- **Practise a restore:** [chapter 14](14-backups.md), step 5.
- **A new Fedora.** Fedora 45 gets updates until **8 December 2027**; the health check reminds you 60 days before. Wait about a month after a new release, so that RPM Fusion and NVIDIA are ready. Do the laptop first, fedorabms last:

```bash
homelab backup
sudo dnf upgrade --refresh
sudo systemctl reboot
```

Then, for example for Fedora 46. **[📖 docs-verified]**

```bash
sudo dnf system-upgrade download --releasever=46
sudo dnf offline reboot
```

If the download step reports a conflict, stop there. Nothing has changed yet. Wait a week and try again.

## 🧹 When a disk gets full

```bash
df -h / /home
podman system df
podman image prune -a
sudo journalctl --vacuum-size=500M
```

> [!CAUTION]
> Never add `--volumes` to a `prune` command. That is where your data is.

## 🔑 Replace the model server's key

🖥️ **homeserver**

```bash
openssl rand -hex 32 | tr -d '\n' | podman secret create --replace llama-api-key -
systemctl --user restart llama-server
```

🗄️ **fedorabms**

```bash
ssh homeserver podman secret inspect --showsecret --format '{{.SecretData}}' llama-api-key | tr -d '\n' | podman secret create --replace llama-api-key -
systemctl --user restart dossier
```

Open WebUI needs it by hand: Admin Panel → Settings → Connections. Restart Karakeep too, if you use it.

## 📚 Sources

- ntfy: https://docs.ntfy.sh/publish/
- Fedora release dates: https://endoflife.date/fedora

🏠 [README](../README.md) · ⬅️ [🧩 15 Adding an app](15-adding-an-app.md) · [🩺 17 Troubleshooting](17-troubleshooting.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
