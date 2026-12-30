# 💿 01 Install Fedora

🏠 [README](../README.md) · ⬅️ [🗺️ 00 Overview](00-overview.md) · [🔑 02 SSH](02-ssh.md) ➡️

## 🎯 What

Fedora 45 KDE on the desktop, Fedora 45 Server on the always-on machine.

## 💡 Why

Both servers and the laptop then share one package manager, one firewall and one security system. What you learn on one works on the others.

## 🔧 Steps

### 1. Download and check the ISO

Get the **KDE Plasma Desktop** ISO and its `CHECKSUM` file from <https://fedoraproject.org/kde/download>, or the **Server** ISO from <https://fedoraproject.org/server/download>. The signature proves the checksum file is Fedora's; the checksum proves the ISO arrived intact. **[📖 docs-verified]**

💻 **X1C**, in the download folder

```fish
curl -O https://fedoraproject.org/fedora.gpg
gpgv --keyring ./fedora.gpg Fedora-*-CHECKSUM
sha256sum -c --ignore-missing Fedora-*-CHECKSUM
```

Expect `Good signature` and `OK`. Write the ISO to a USB stick with **Fedora Media Writer**.

### 2. Prepare the machine

- **Save anything you still need.** The installer erases the disk you choose.
- **Unplug the data cables of the hard disks.** The installer can't erase a disk it can't see.
- BIOS: CSM off (UEFI only), virtualization (SVM) on. Secure Boot is optional, see [the deferred page](deferred/secure-boot.md).

### 3. Install

Boot the stick through its **UEFI** entry. Choose "Use entire disk" on the NVMe and keep the default layout: it is the one Fedora tests. Create the user `reza` as an administrator.

### 4. First update

```bash
sudo dnf upgrade --refresh
sudo systemctl reboot
```

🖥️ **homeserver**: give it its name.

```bash
sudo hostnamectl set-hostname Fortress-Domina
```

## ✅ Verify

```bash
grep PRETTY /etc/os-release
getenforce
systemctl --failed
ip -br address
```

Expect Fedora 45, `Enforcing`, `0 loaded units listed`, and the address from [the overview](00-overview.md). **[✅ ran here]**

## 📚 Sources

- Verify a Fedora download: https://fedoraproject.org/security
- Fedora KDE: https://fedoraproject.org/kde/

🏠 [README](../README.md) · ⬅️ [🗺️ 00 Overview](00-overview.md) · [🔑 02 SSH](02-ssh.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
