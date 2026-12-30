# 🎮 05 NVIDIA driver

🏠 [README](../README.md) · ⬅️ [🔄 04 Updates](04-updates.md) · [🕹️ 06 Gaming](06-gaming.md) ➡️

## 🎯 What

The NVIDIA driver from RPM Fusion, rebuilt automatically for each new kernel.

## 💡 Why

Fedora ships only the open `nouveau` driver, which can't run CUDA, and CUDA is what the AI server needs. RPM Fusion's `akmod` package compiles the module for every kernel you install.

## 🔧 Steps

All on 🖥️ **homeserver**.

### 1. RPM Fusion, with its keys checked

Fedora itself ships the official keys. Compare both fingerprints with the ones below. **[✅ ran here]**

```bash
sudo dnf install distribution-gpg-keys
cd /usr/share/distribution-gpg-keys/rpmfusion
gpg --show-keys --with-fingerprint RPM-GPG-KEY-rpmfusion-free-fedora-2020 RPM-GPG-KEY-rpmfusion-nonfree-fedora-2020
```

| Repository | Fingerprint |
| --- | --- |
| free | `E9A4 91A3 DE24 7814 E7E0 67EA E06F 8ECD D651 FF2E` |
| nonfree | `79BD B88F 9BBF 7391 0FD4 095B 6A2A F961 9484 3C65` |

Import them **from that same folder** (from any other folder it fails with "import read failed"), then install:

```bash
sudo rpmkeys --import RPM-GPG-KEY-rpmfusion-free-fedora-2020 RPM-GPG-KEY-rpmfusion-nonfree-fedora-2020
sudo dnf install --setopt=localpkg_gpgcheck=1 "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm" "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"
```

### 2. Boot into the newest kernel

The module is built for the newest kernel, so run that one first.

```bash
sudo dnf upgrade --refresh
sudo dnf install akmods kernel-devel-matched
sudo systemctl reboot
```

### 3. Install the driver

```bash
sudo dnf install akmod-nvidia xorg-x11-drv-nvidia-cuda
```

`dnf` finishes **before** the module is built. Install the small checking script and wait for its `OK`:

```bash
cd ~/fedora-45-homelab/machines/homeserver
sudo install -o root -g root -m 755 usr/local/sbin/gpu-kernel-check /usr/local/sbin/
sudo restorecon -v /usr/local/sbin/gpu-kernel-check
sudo gpu-kernel-check
```

The script: [`gpu-kernel-check`](../machines/homeserver/usr/local/sbin/gpu-kernel-check). Then:

```bash
sudo systemctl reboot
```

## ✅ Verify

```bash
nvidia-smi
modinfo -F license nvidia
lspci -k | grep -A3 -i vga
```

Expect the GTX 1660 SUPER with 6144 MiB, `Dual MIT/GPL` (the open kernel module) and `Kernel driver in use: nvidia`. Tested with driver 620.85.02 on kernel 7.3.11.

Harmless log lines: "module verification failed … tainting kernel" (Secure Boot is off) and one "i2c timeout" at boot.

## 🚫 Don't

- Don't run `sudo dnf remove "*nvidia*"`. It also removes the card's firmware.
- Don't add `nouveau` blacklists or `nvidia-drm.modeset=1` by hand. The package does both.

## ⏪ Undo

```bash
sudo dnf remove akmod-nvidia xorg-x11-drv-nvidia-cuda
sudo systemctl reboot
```

## 📚 Sources

- RPM Fusion, NVIDIA: https://rpmfusion.org/Howto/NVIDIA
- RPM Fusion keys: https://rpmfusion.org/keys

🏠 [README](../README.md) · ⬅️ [🔄 04 Updates](04-updates.md) · [🕹️ 06 Gaming](06-gaming.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
