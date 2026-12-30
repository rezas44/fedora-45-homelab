# 📁 Samba

🏠 [README](../../README.md)

Shared folders for the family: one for everybody, and a private one per person. Works with Windows, macOS, Linux and phones.

| | |
| --- | --- |
| Runs on | 🖥️ homeserver, as a normal Fedora service (no container) |
| Settings | [`smb.conf`](smb.conf) |

> **[📖 docs-verified]** Not yet run on this setup.

## 🔧 Steps

All on 🖥️ **homeserver**, with a disk mounted at `/srv/share` (as in [chapter 07](../../docs/07-model-disk.md), with another label and folder).

**1. Install, and make the shared folder**

```bash
sudo dnf install samba
sudo groupadd family
sudo mkdir -p /srv/share/shared /srv/share/private
sudo chgrp family /srv/share/shared
sudo chmod 2770 /srv/share/shared
sudo semanage fcontext -a -t samba_share_t '/srv/share/(shared|private)(/.*)?'
sudo restorecon -Rv /srv/share
```

**2. One person at a time.** The example is `alice`. The account can use the shares and can't log in to the computer:

```bash
sudo useradd --no-create-home --shell /usr/sbin/nologin --groups family alice
sudo install -d -o alice -g alice -m 700 /srv/share/private/alice
sudo restorecon -Rv /srv/share/private/alice
sudo smbpasswd -a alice
```

**3. Settings**

```bash
sudo cp /etc/samba/smb.conf /etc/samba/smb.conf.fedora
sudo install -o root -g root -m 644 ~/fedora-45-homelab/apps/samba/smb.conf /etc/samba/smb.conf
sudo restorecon -v /etc/samba/smb.conf
testparm -s
sudo systemctl enable --now smb
```

**4. Firewall**, one rule per family device. Give each a fixed address in the router first. The example is `192.168.0.50`:

```bash
sudo firewall-cmd --permanent --zone=FedoraServer --add-rich-rule='rule family="ipv4" source address="192.168.0.50" destination address="192.168.0.200" service name="samba" accept'
sudo firewall-cmd --reload
```

## ✅ Verify

On the family device, open `\\192.168.0.200\shared` (Windows) or `smb://192.168.0.200/shared` (others) and sign in. `private` must show only that person's own files.

## ⏪ Undo

```bash
sudo systemctl disable --now smb
sudo cp /etc/samba/smb.conf.fedora /etc/samba/smb.conf
```

> [!NOTE]
> Shared folders are not a backup. Keep a second copy of anything that matters.

## 📚 Sources

- https://docs.fedoraproject.org/en-US/quick-docs/samba/
- `man smb.conf`

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
