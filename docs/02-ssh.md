# 🔑 02 SSH

🏠 [README](../README.md) · ⬅️ [💿 01 Install Fedora](01-install.md) · [🔥 03 Firewall](03-firewall.md) ➡️

## 🎯 What

Log in to the servers from the laptop with a key, and switch password logins off.

## 💡 Why

A password can be guessed. A key can't. Doing SSH first also means the rest of the guide can be pasted from the laptop.

## 🔧 Steps

### 1. Switch the SSH server on

🖥️ **homeserver**, at its own keyboard (Fedora Server has it on already). **[✅ ran here]**

```bash
sudo systemctl enable --now sshd
ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub
```

Keep the printed fingerprint in view for step 3.

### 2. Make a key per server and name the servers

💻 **X1C.** Skip a `ssh-keygen` line if that key already exists. **[✅ ran here]**

```fish
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_homeserver -C "x1c to homeserver"
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_fedorabms -C "x1c to fedorabms"
```

Create `~/.ssh/config` with `micro ~/.ssh/config` (mode 600):

```text
Host homeserver
    HostName 192.168.0.200
    User reza
    IdentityFile ~/.ssh/id_ed25519_homeserver
    IdentitiesOnly yes

Host fedorabms
    HostName 192.168.0.203
    User reza
    IdentityFile ~/.ssh/id_ed25519_fedorabms
    IdentitiesOnly yes
```

### 3. Install the keys

💻 **X1C.** Compare the fingerprint it shows with step 1 before you type `yes`.

```fish
ssh-copy-id -i ~/.ssh/id_ed25519_homeserver.pub homeserver
ssh-copy-id -i ~/.ssh/id_ed25519_fedorabms.pub fedorabms
ssh homeserver hostname
```

> [!NOTE]
> "Host key verification failed" after a reinstall is expected: the machine has a new identity. Remove the old one with `ssh-keygen -R homeserver; ssh-keygen -R 192.168.0.200`.

### 4. Keys only

First copy the repository to the servers ([chapter 00](00-overview.md), "Getting the files onto the servers").

On **both servers**. Keep the current SSH window open until the check below works. **[✅ ran here]**

```bash
cd ~/fedora-45-homelab/machines/homeserver
sudo install -o root -g root -m 600 etc/ssh/sshd_config.d/10-hardening.conf /etc/ssh/sshd_config.d/
sudo restorecon -v /etc/ssh/sshd_config.d/10-hardening.conf
sudo sshd -t && sudo systemctl restart sshd
```

The file: [`10-hardening.conf`](../machines/homeserver/etc/ssh/sshd_config.d/10-hardening.conf). It is the same for both servers.

### 5. Servers to each other

Each server gets its own key for the other one, usable only from its own address. **[✅ ran here]**

🗄️ **fedorabms**

```bash
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_homeserver -N '' -C "fedorabms to homeserver"
cat ~/.ssh/id_ed25519_homeserver.pub
```

🖥️ **homeserver**: `micro ~/.ssh/authorized_keys`, add that line with `from="192.168.0.203" ` in front of it. Repeat the other way round with `from="192.168.0.200" `. Add the same kind of `Host` block as in step 2 to `~/.ssh/config` on each.

### 6. Containers on the laptop can use your keys too

A **Distrobox** or **Toolbox** container shares your home folder, your screen and your SSH agent (the program that holds unlocked keys). It keeps your system tidy, but it is **not a security wall**: any program or AI assistant in it can read your files, and can log in to the servers while a key is loaded.

- Load a server key for a limited time only. 💻 **X1C:** `ssh-add -t 1h ~/.ssh/id_ed25519_homeserver`. `ssh-add -l` shows what is loaded, `ssh-add -D` unloads everything.
- Use one key per purpose: one per server, another one for GitHub.
- Software you don't trust belongs in a virtual machine, not in such a container.

> [!CAUTION]
> Deleting such a container with its own home folder deletes everything in that folder. First copy what you need, and check the copy: [chapter 14](14-backups.md), step 3.

## ✅ Verify

💻 **X1C**, in a new window

```fish
ssh homeserver hostname
ssh -o PubkeyAuthentication=no homeserver
```

The first prints the hostname. The second must end in `Permission denied (publickey)`.

## ⏪ Undo

```bash
sudo rm /etc/ssh/sshd_config.d/10-hardening.conf
sudo systemctl restart sshd
```

## 📚 Sources

- `man sshd_config`, `man ssh_config`, `man sshd` (section AUTHORIZED_KEYS FILE FORMAT for `from=`)

🏠 [README](../README.md) · ⬅️ [💿 01 Install Fedora](01-install.md) · [🔥 03 Firewall](03-firewall.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
