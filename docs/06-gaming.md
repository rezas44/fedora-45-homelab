# 🕹️ 06 Gaming

🏠 [README](../README.md) · ⬅️ [🎮 05 NVIDIA driver](05-nvidia.md) · [💾 07 Model disk](07-model-disk.md) ➡️

## 🎯 What

Steam, a performance mode and an FPS display. Optional: skip it if you don't play.

## 🔧 Steps

🖥️ **homeserver** **[✅ ran here]**

```bash
sudo dnf install steam xorg-x11-drv-nvidia-libs.i686 gamemode gamemode.i686 mangohud mangohud.i686 vulkan-tools
sudo usermod -aG gamemode "$USER"
```

The 32-bit NVIDIA libraries must be named by hand. Steam only pulls in the ones for AMD and Intel.

**Undo one side effect.** A dependency (`yama-ptrace-enable`) lets any program inspect any other program of yours. Set it back:

```bash
cd ~/fedora-45-homelab/machines/homeserver
sudo install -o root -g root -m 644 etc/sysctl.d/90-ptrace.conf /etc/sysctl.d/
sudo restorecon -v /etc/sysctl.d/90-ptrace.conf
sudo systemctl reboot
```

In Steam, right-click a game → Properties → Launch options:

- `gamemoderun %command%` for full processor speed while playing
- `mangohud gamemoderun %command%` to see the FPS as well

**Free the card before you play.** A loaded model holds up to 4 GB of its memory. It unloads by itself after 10 minutes, or at once with:

```bash
systemctl --user stop llama-server
```

## ✅ Verify

```bash
sysctl kernel.yama.ptrace_scope
ls /dev/ntsync
vulkaninfo --summary | grep deviceName
id -nG | grep gamemode
```

Expect `1`, the device file, the GTX 1660 SUPER, and your groups. Over SSH `vulkaninfo` also prints display warnings; ignore them.

## 📚 Sources

- RPM Fusion Steam: https://rpmfusion.org/Howto/Steam
- GameMode: https://github.com/FeralInteractive/gamemode

🏠 [README](../README.md) · ⬅️ [🎮 05 NVIDIA driver](05-nvidia.md) · [💾 07 Model disk](07-model-disk.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
