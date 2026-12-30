# 🔄 04 Updates

🏠 [README](../README.md) · ⬅️ [🔥 03 Firewall](03-firewall.md) · [🎮 05 NVIDIA driver](05-nvidia.md) ➡️

## 🎯 What

Security updates install by themselves. Everything else, and every reboot, waits for you.

## 💡 Why

A server that waits for a person to install security fixes falls behind. A server that reboots by itself interrupts your work, and may reboot before the NVIDIA driver is built for the new kernel.

## 🔧 Steps

On **both servers**. On the desktop, finish [chapter 05](05-nvidia.md) first, so an update can't start in the middle of the driver install. **[✅ ran here]**

```bash
sudo dnf install dnf5-plugin-automatic
cd ~/fedora-45-homelab/machines/homeserver
sudo install -o root -g root -m 644 etc/dnf/automatic.conf /etc/dnf/automatic.conf
sudo restorecon -v /etc/dnf/automatic.conf
sudo systemctl enable --now dnf5-automatic.timer
```

The file: [`automatic.conf`](../machines/homeserver/etc/dnf/automatic.conf).

🖥️ **homeserver** only: System Settings → Software Update → set updates to **manual**. One tool should install updates, not two.

Once a month, by hand ([chapter 16](16-maintenance.md)):

```bash
sudo dnf upgrade --refresh
```

> [!CAUTION]
> On the desktop, run `sudo gpu-kernel-check` after a kernel update and reboot only when it says `OK`.

## ✅ Verify

```bash
systemctl list-timers dnf5-automatic.timer
```

A date under `NEXT` means it is active.

## ⏪ Undo

```bash
sudo systemctl disable --now dnf5-automatic.timer
```

## 📚 Sources

- DNF5 automatic: https://dnf5.readthedocs.io/en/latest/dnf5_plugins/automatic.8.html

🏠 [README](../README.md) · ⬅️ [🔥 03 Firewall](03-firewall.md) · [🎮 05 NVIDIA driver](05-nvidia.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
