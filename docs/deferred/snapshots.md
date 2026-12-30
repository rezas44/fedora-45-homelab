# 📸 Snapshots and rollback (not set up)

🏠 [README](../../README.md)

> [!NOTE]
> Left out on purpose: the desktop can be reinstalled from this guide, and backups protect the data. This page is for the day you want an undo for bad updates.

> **[🧪 tested]** On Fedora 45 in two virtual machines on 14 December 2026: automatic snapshots, rollback, and the rescue with an older kernel. Never run on a real machine. Practise in a virtual machine first.

A **snapshot** is a frozen copy of the system on the same disk. It is **not a backup**: if the disk dies, it dies too.

## 0. Does it fit?

🖥️ **homeserver**

```bash
findmnt -no FSTYPE /
findmnt -nvo SOURCE,FSROOT /
```

The first must print `btrfs`, the second must end in `/root`. Otherwise stop: this recipe doesn't apply. Fedora Server normally uses XFS, so it won't fit fedorabms.

| Covered | Not covered |
| --- | --- |
| programs, libraries, `/etc`, the package list | `/home` with all container data, `/boot` with the kernels |

## 1. A place for snapshots

```bash
sudo mount -o subvolid=5 $(findmnt -nvo SOURCE /) /mnt
sudo btrfs subvolume create /mnt/.snapshots
sudo umount /mnt
sudo mkdir /.snapshots
sudo micro /etc/fstab
```

In `/etc/fstab`, copy the line for `/home`. In the copy, change `/home` to `/.snapshots` and `subvol=home` to `subvol=.snapshots`. Then:

```bash
sudo systemctl daemon-reload
sudo mount /.snapshots
findmnt /.snapshots
```

The last command must print one line.

## 2. A snapshot before and after every dnf change

```bash
sudo dnf install snapper libdnf5-plugin-actions
sudo cp /usr/share/snapper/config-templates/default /etc/snapper/configs/root
sudo sed -i 's/^SNAPPER_CONFIGS=.*/SNAPPER_CONFIGS="root"/' /etc/sysconfig/snapper
sudo snapper set-config TIMELINE_CREATE=no NUMBER_LIMIT=20
sudo snapper create -d 'Clean install'
sudo cp ~/fedora-45-homelab/docs/deferred/snapper.actions /etc/dnf/libdnf5-plugins/actions.d/snapper.actions
sudo restorecon -v /etc/dnf/libdnf5-plugins/actions.d/snapper.actions
sudo systemctl enable --now snapper-cleanup.timer
```

The file: [`snapper.actions`](snapper.actions). Don't use `snapper create-config`: it fails because `/.snapshots` exists already.

**Check:** `sudo dnf install figlet`, then `sudo snapper list` shows a `pre` and a `post` line.

## 3. Roll back

> [!CAUTION]
> **The trap: snapshots hold no kernels.** Without choosing the matching kernel in the last step, the machine stops in "emergency mode" with no way to log in. You then need its own monitor and keyboard: restart, and pick the older kernel in the start menu. The NVIDIA driver must also exist for that kernel.

Find the number of the `pre` snapshot from before the trouble, here `4`, and its newest kernel:

```bash
sudo snapper list
ls /.snapshots/4/snapshot/usr/lib/modules
```

Build the restored system **first**:

```bash
sudo mount -o subvolid=5 $(findmnt -nvo SOURCE /) /mnt
sudo btrfs subvolume snapshot /mnt/.snapshots/4/snapshot /mnt/root-new
ls -A /mnt
```

Stop if `root-new` isn't listed. Otherwise swap it in:

```bash
sudo mv /mnt/root /mnt/root-old
sudo mv /mnt/root-new /mnt/root
ls -A /mnt
```

There must be a `root` again. Put in the kernel version you noted, then restart:

```bash
sudo grubby --set-default /boot/vmlinuz-7.2.11-300.fc45.x86_64
sudo systemctl reboot
```

After a good day, delete the old system. This can't be undone:

```bash
sudo mount -o subvolid=5 $(findmnt -nvo SOURCE /) /mnt
sudo btrfs subvolume delete -R /mnt/root-old
sudo umount /mnt
```

## ⏪ Undo the automatic snapshots

```bash
sudo rm /etc/dnf/libdnf5-plugins/actions.d/snapper.actions
```

## 📚 Sources

- http://snapper.io/documentation.html
- https://btrfs.readthedocs.io/en/latest/Subvolumes.html
- `man libdnf5-actions`

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
