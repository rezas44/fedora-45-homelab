# 💾 07 Model disk

🏠 [README](../README.md) · ⬅️ [🕹️ 06 Gaming](06-gaming.md) · [🦭 08 Podman with GPU](08-podman-gpu.md) ➡️

## 🎯 What

One hard disk, mounted at `/srv/models`, for model files.

## 💡 Why

Model files are big and can be downloaded again, so they suit an old disk and need no backup. Keep nothing there that exists only once.

## 🔧 Steps

All on 🖥️ **homeserver**.

### 1. Is the disk healthy?

Reconnect the disks, then test each one. The long test takes about two hours. **[✅ ran here]**

```bash
sudo dnf install smartmontools
lsblk -o NAME,SIZE,MODEL,FSTYPE,MOUNTPOINT
sudo smartctl -t long /dev/sdb
```

Afterwards:

```bash
sudo smartctl -l selftest /dev/sdb
sudo smartctl -A /dev/sdb | grep -E 'Reallocated_Sector|Pending|Offline_Unc|CRC'
sudo systemctl enable --now smartd
```

Use a disk whose test says "Completed without error" with 0 pending and 0 uncorrectable sectors. Reallocated sectors that keep growing mean it is dying.

### 2. Format it

> [!CAUTION]
> This erases the whole disk. Check the name with `lsblk` first, and replace `sdX`. Disk letters can change between boots.

```text
sudo wipefs -a /dev/sdX
sudo parted /dev/sdX -- mklabel gpt mkpart models ext4 1MiB 100%
sudo mkfs.ext4 -L models /dev/sdX1
```

### 3. Mount it at every boot

```bash
sudo mkdir -p /srv/models
sudo cp /etc/fstab /etc/fstab.backup
echo 'LABEL=models /srv/models ext4 defaults,noatime,nofail,x-systemd.device-timeout=10s 0 2' | sudo tee -a /etc/fstab
sudo systemctl daemon-reload
sudo mount -a
sudo chown "$USER:$USER" /srv/models
```

`nofail` lets the PC start even if this disk dies.

### 4. Let containers read it

SELinux blocks containers from files that have no container label. Set it once for the whole disk:

```bash
sudo dnf install policycoreutils-python-utils
sudo semanage fcontext -a -t container_ro_file_t '/srv/models(/.*)?'
sudo restorecon -RFv /srv/models
```

`-F` is needed: without it, `restorecon` leaves labels alone that a container set earlier.

### 5. Download the models

From Hugging Face, in the browser. Search for the **file name**; the uploader is in the table. Put the files in `/srv/models`.

| Role | File | Uploader | Good at |
| --- | --- | --- | --- |
| `generalist` | `Qwen3.5-4B-Q4_K_M.gguf` | unsloth | everyday work, tool calls, Dossier |
| `researcher` | `allenai_DR-Tulu2-4B-Q4_K_M.gguf` | bartowski | searching and research |
| `scientist` | `Sumeru.i1-Q4_K_M.gguf` | mradermacher | science and maths |
| `writer` | `gemma-4-E4B-it-qat-UD-Q4_K_XL.gguf` | unsloth | writing, checking the others |

These four fit a 6 GB card with room for a long text. A 9B model does not.

## ✅ Verify

Compare each checksum with the one on the file's Hugging Face page:

```bash
findmnt /srv/models
ls -Z /srv/models
sha256sum /srv/models/*.gguf
```

## 📚 Sources

- smartctl: https://www.smartmontools.org/
- Unsloth model documentation: https://unsloth.ai/docs

🏠 [README](../README.md) · ⬅️ [🕹️ 06 Gaming](06-gaming.md) · [🦭 08 Podman with GPU](08-podman-gpu.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
