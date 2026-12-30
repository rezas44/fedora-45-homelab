# 📮 10 Dossier

🏠 [README](../README.md) · ⬅️ [🧠 09 Model server](09-llama-server.md) · [💬 11 Open WebUI](11-open-webui.md) ➡️

## 🎯 What

[Dossier](https://github.com/AienTech/dossier), a job-search app: it stores your profile, scores job postings, and writes tailored resumes and letters. It runs on the always-on server with its own database.

## 💡 Why

Your CV is personal. Here it stays in your own database, and only the model on your own desktop reads it.

## 🔧 Steps

All on 🗄️ **fedorabms**.

### 1. Prepare the server

**[✅ ran here]**

```bash
podman --version
sudo loginctl enable-linger "$USER"
mkdir -p ~/.config/containers/systemd
```

### 2. Secrets

Each line makes one random secret without showing it. **[✅ ran here]**, in a slightly different form

```bash
openssl rand -hex 32 | tr -d '\n' | podman secret create dossier-db-password -
openssl rand -hex 32 | tr -d '\n' | podman secret create dossier-secret -
printf 'postgresql://dossier:%s@dossier-db:5432/dossier' "$(podman secret inspect --showsecret --format '{{.SecretData}}' dossier-db-password)" | podman secret create dossier-db-url -
```

Fetch the model server's key from the desktop, straight into a secret:

```bash
ssh homeserver podman secret inspect --showsecret --format '{{.SecretData}}' llama-api-key | tr -d '\n' | podman secret create llama-api-key -
```

Choose your login password. Dossier stores only a hash of it:

```bash
podman run --rm -it ghcr.io/aientech/dossier:v1.16.0 hash-password
```

Copy the hash it prints, run this, paste, press Enter (nothing shows while you paste):

```bash
read -rsp 'Paste the hash: ' HASH && printf '%s' "$HASH" | podman secret create dossier-password-hash - && unset HASH
```

> [!IMPORTANT]
> Save `dossier-secret` and `dossier-db-password` in your password manager. Backups don't contain them, and without `dossier-secret` Dossier can't read the keys it saved. This prints one: `podman secret inspect --showsecret --format '{{.SecretData}}' dossier-secret`

### 3. The files

```bash
cd ~/fedora-45-homelab/machines/fedorabms/home/.config/containers/systemd
cp edge.network dossier* ~/.config/containers/systemd/
systemctl --user daemon-reload
systemctl --user start dossier
```

| File | What it is |
| --- | --- |
| [`dossier.container`](../machines/fedorabms/home/.config/containers/systemd/dossier.container) | the app |
| [`dossier-db.container`](../machines/fedorabms/home/.config/containers/systemd/dossier-db.container) | its PostgreSQL database |
| [`edge.network`](../machines/fedorabms/home/.config/containers/systemd/edge.network) | the network Caddy uses to reach the apps |
| [`dossier-internal.network`](../machines/fedorabms/home/.config/containers/systemd/dossier-internal.network) | app to database only, no internet |

## ✅ Verify

```bash
systemctl --user --no-pager status dossier dossier-db | grep -E 'service -|Active'
curl -s -o /dev/null -w '%{http_code}\n' http://127.0.0.1:3000/api/health
podman exec dossier node -e "fetch('http://192.168.0.200:8080/health').then(r=>console.log(r.status))"
```

Expect `active (running)` twice, `200`, and `200` again: the container reaches the model server. The website itself comes with HTTPS in [chapter 12](12-caddy.md).

Then sign in, open **Settings → AI provider** and run its connection test.

## 🔎 Good to know

- Dossier also makes its own backup every night at 03:00 and keeps 14 of them.
- Version 1.17.0 came out after this setup was built on 1.16.0. To move, see [Maintenance](16-maintenance.md), after your first backup.

## ⏪ Undo

```bash
systemctl --user stop dossier dossier-db
rm ~/.config/containers/systemd/dossier*
systemctl --user daemon-reload
```

Your data stays in the volumes `dossier-db` and `dossier-data`.

## 📚 Sources

- Dossier: https://github.com/AienTech/dossier
- Quadlet: https://docs.podman.io/en/latest/markdown/podman-systemd.unit.5.html

🏠 [README](../README.md) · ⬅️ [🧠 09 Model server](09-llama-server.md) · [💬 11 Open WebUI](11-open-webui.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
