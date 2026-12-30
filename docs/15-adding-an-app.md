# 🧩 15 Adding an app

🏠 [README](../README.md) · ⬅️ [🛟 14 Backups](14-backups.md) · [🧰 16 Maintenance](16-maintenance.md) ➡️

## 🎯 What

Every app in [`apps/`](../apps/README.md) installs with one command.

> [!TIP]
> Before you add anything, read [when to add which](18-setup-plan.md). An app you don't open every week costs more than it gives.

## 🔧 Steps

The example is FreshRSS.

### 1. Read the app's page

[`apps/freshrss/README.md`](../apps/freshrss/README.md) says how much memory it needs and whether you must choose a password first.

### 2. Install

🗄️ **fedorabms**

```bash
free -h | grep Mem
homelab install freshrss
```

Keep more than 1 GB in the `available` column after adding the app's memory. The command

1. stops if something is missing, before it changes anything
2. makes the random secrets the app needs
3. downloads the images and starts the app
4. adds its web address to Caddy, and takes it out again if Caddy refuses it
5. waits until the app answers

### 3. Add the name

💻 **X1C** and 🖥️ **homeserver**. The command printed this line for you:

```bash
echo '192.168.0.203 feeds.home.arpa' | sudo tee -a /etc/hosts
```

### 4. Create your account at once

In most apps the first visitor becomes the administrator.

### 5. Save the new secrets

If it said "Made the secret …", put that secret into your password manager: [chapter 21](21-emergencies.md).

Backups include the app from the next night on.

## ⚙️ Change a setting or a version

Always the same three steps, so that this repository stays the truth:

1. 💻 Change the file in the repository.
2. 💻 `bash tools/deploy.sh`
3. 🗄️ `homelab update freshrss`

`update` shows exactly what will change, asks, saves the current state, and tells you if the app doesn't come back. Then `homelab rollback freshrss` returns to the version and the data from before.

> [!WARNING]
> Don't edit the files in `~/.config/containers/systemd/` directly. The next update would undo your change.

## ⏪ Remove an app

```bash
systemctl --user stop freshrss
rm ~/.config/caddy/sites/feeds.caddy
rm ~/.config/containers/systemd/freshrss*
systemctl --user daemon-reload
podman exec caddy caddy reload --config /etc/caddy/Caddyfile
```

The data stays. To delete that as well, and for good: `podman volume rm freshrss-data freshrss-extensions`.

## 🖥️ Apps on the desktop

Immich and Jellyfin need the desktop's disk and card.

1. 🖥️ `homelab install jellyfin`
2. 🗄️ `homelab site jellyfin`
3. 🖥️ One firewall rule, so that only Caddy reaches the app. For Jellyfin the port is 8096, for Immich 2283:

```bash
sudo firewall-cmd --permanent --zone=FedoraServer --add-rich-rule='rule family="ipv4" source address="192.168.0.203" destination address="192.168.0.200" port port="8096" protocol="tcp" accept'
sudo firewall-cmd --reload
```

## 📱 Phones

A phone has no `/etc/hosts` file, and the firewall doesn't know its address. The apps reach your phone once [remote access](deferred/remote-access.md) is set up. Alerts already do: [chapter 16](16-maintenance.md).

## 🧱 Your own app

Copy a similar folder in `apps/`, change it, and add one line to [`ops/apps.conf`](../ops/apps.conf). `bash tools/check-all.sh` then checks the files, and every command above works for it.

🏠 [README](../README.md) · ⬅️ [🛟 14 Backups](14-backups.md) · [🧰 16 Maintenance](16-maintenance.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
