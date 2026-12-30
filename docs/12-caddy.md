# 🔒 12 HTTPS with Caddy

🏠 [README](../README.md) · ⬅️ [💬 11 Open WebUI](11-open-webui.md) · [🤖 13 AI assistants](13-ai-assistants.md) ➡️

## 🎯 What

[Caddy](https://caddyserver.com/) puts every app behind its own HTTPS address, such as `https://chat.home.arpa`.

## 💡 Why

- Passwords and your CV travel encrypted, also at home.
- Browsers allow some features only over HTTPS.
- Only port 443 is open. The apps themselves are never on the network.

The names exist only at home, so no public authority can certify them. Caddy runs its own small authority, and you tell your computers to trust it.

## 🔧 Steps

### 1. Allow port 443 without root

🗄️ **fedorabms** **[✅ ran here]**

```bash
cd ~/fedora-45-homelab/machines/fedorabms
sudo install -o root -g root -m 644 etc/sysctl.d/90-unprivileged-443.conf /etc/sysctl.d/
sudo restorecon -v /etc/sysctl.d/90-unprivileged-443.conf
sudo sysctl --system | grep unprivileged
```

### 2. The files

```bash
mkdir -p ~/.config/caddy/sites
cp home/.config/caddy/Caddyfile ~/.config/caddy/
cp home/.config/caddy/sites/*.caddy ~/.config/caddy/sites/
cp home/.config/containers/systemd/caddy* ~/.config/containers/systemd/
systemctl --user daemon-reload
systemctl --user start caddy
```

[`Caddyfile`](../machines/fedorabms/home/.config/caddy/Caddyfile) is only a frame. Each app has one small file in [`sites/`](../machines/fedorabms/home/.config/caddy/sites/), so adding or removing an app never touches the others.

<details>
<summary>You already run Caddy with one single Caddyfile?</summary>

Keep a copy, switch to the frame, and check before you reload. A mistake then can't take the sites down. **[📖 docs-verified]**

```bash
cp ~/.config/caddy/Caddyfile ~/Caddyfile.old
mkdir -p ~/.config/caddy/sites
cp ~/fedora-45-homelab/machines/fedorabms/home/.config/caddy/sites/*.caddy ~/.config/caddy/sites/
cp ~/fedora-45-homelab/machines/fedorabms/home/.config/caddy/Caddyfile ~/.config/caddy/
podman exec caddy caddy validate --config /etc/caddy/Caddyfile && podman exec caddy caddy reload --config /etc/caddy/Caddyfile
```

To go back: `cp ~/Caddyfile.old ~/.config/caddy/Caddyfile` and run the last line again.

</details>

### 3. Teach your computers the names

💻 **X1C** and 🖥️ **homeserver**. They have no home DNS server, so the names go into a file. **[✅ ran here]**

```bash
echo '192.168.0.203 dossier.home.arpa chat.home.arpa' | sudo tee -a /etc/hosts
```

### 4. Trust the certificate authority

🗄️ **fedorabms**

```bash
podman cp caddy:/data/caddy/pki/authorities/local/root.crt ~/caddy-fedorabms.crt
openssl x509 -noout -fingerprint -sha256 -in ~/caddy-fedorabms.crt
```

💻 **X1C** (on the desktop, run the same lines)

```fish
scp fedorabms:caddy-fedorabms.crt ~/
openssl x509 -noout -fingerprint -sha256 -in ~/caddy-fedorabms.crt
sudo cp ~/caddy-fedorabms.crt /etc/pki/ca-trust/source/anchors/
sudo update-ca-trust
```

The two fingerprints must match.

**Browsers need it separately:**

- **Firefox:** Settings → Privacy & Security → View Certificates → Authorities → Import → tick "Trust this CA to identify websites"
- **Chrome, Chromium, Brave:** `chrome://certificate-manager` → Custom → Installed by you → Trusted Certificates → Import

> [!CAUTION]
> The authority's private key is in the volume `caddy-data`. Whoever has it can fake any website for your computers. The backup contains it too, so keep the backup private.

## ✅ Verify

💻 **X1C**

```fish
curl -sI https://chat.home.arpa | head -1
curl -s https://chat.home.arpa/health
```

Expect `HTTP/2 200` and `{"status":true}`, with no certificate error. The browser shows a closed padlock.

## ⏪ Undo

```bash
systemctl --user stop caddy
rm ~/.config/containers/systemd/caddy*
systemctl --user daemon-reload
```

On each computer, delete the line in `/etc/hosts` and the file in `/etc/pki/ca-trust/source/anchors/`, then run `sudo update-ca-trust`.

## 📚 Sources

- Caddy, local HTTPS: https://caddyserver.com/docs/automatic-https#local-https
- The name `home.arpa`: https://www.rfc-editor.org/rfc/rfc8375

🏠 [README](../README.md) · ⬅️ [💬 11 Open WebUI](11-open-webui.md) · [🤖 13 AI assistants](13-ai-assistants.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
