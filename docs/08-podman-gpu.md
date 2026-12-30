# 🦭 08 Podman with GPU

🏠 [README](../README.md) · ⬅️ [💾 07 Model disk](07-model-disk.md) · [🧠 09 Model server](09-llama-server.md) ➡️

## 🎯 What

Containers that run without root rights and can use the graphics card.

## 💡 Why

The AI server comes as a container image. Without root rights, a bug inside it can't take over the PC.

## 🔧 Steps

All on 🖥️ **homeserver**.

### 1. NVIDIA's container repository, with its key checked

**[✅ ran here]**

```bash
curl -fsSL -o /tmp/nvidia.key https://nvidia.github.io/libnvidia-container/gpgkey
gpg --show-keys --with-fingerprint /tmp/nvidia.key
```

The fingerprint must be `C95B 321B 61E8 8C18 09C4 F759 DDCA E044 F796 ECB0`. An expired subkey from 2021 in the list is harmless. Only if it matches:

```bash
sudo install -o root -g root -m 644 /tmp/nvidia.key /etc/pki/rpm-gpg/RPM-GPG-KEY-nvidia-container-toolkit
cd ~/fedora-45-homelab/machines/homeserver
sudo install -o root -g root -m 644 etc/yum.repos.d/nvidia-container-toolkit.repo /etc/yum.repos.d/
sudo restorecon -v /etc/pki/rpm-gpg/RPM-GPG-KEY-nvidia-container-toolkit /etc/yum.repos.d/nvidia-container-toolkit.repo
sudo dnf install nvidia-container-toolkit
```

The file: [`nvidia-container-toolkit.repo`](../machines/homeserver/etc/yum.repos.d/nvidia-container-toolkit.repo).

### 2. Describe the card to Podman, and allow it in SELinux

```bash
sudo systemctl enable --now nvidia-cdi-refresh.path nvidia-cdi-refresh.service
sudo setsebool -P container_use_devices on
```

The first line writes the card's description again after each driver update.

### 3. Start containers at boot

```bash
sudo loginctl enable-linger "$USER"
```

Without this, your containers only run while you are logged in.

## ✅ Verify

```bash
nvidia-ctk cdi list
podman run --rm --device nvidia.com/gpu=all docker.io/nvidia/cuda:12.4.1-base-ubuntu22.04 nvidia-smi
sudo ausearch -m avc -ts recent
```

Expect `nvidia.com/gpu=all` in the list, the card's table from inside the container, and `<no matches>`.

## ⏪ Undo

```bash
sudo dnf remove nvidia-container-toolkit
sudo setsebool -P container_use_devices off
```

## 📚 Sources

- NVIDIA Container Toolkit: https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html
- CDI: https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/cdi-support.html

🏠 [README](../README.md) · ⬅️ [💾 07 Model disk](07-model-disk.md) · [🧠 09 Model server](09-llama-server.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
