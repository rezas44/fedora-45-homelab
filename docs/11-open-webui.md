# 💬 11 Open WebUI

🏠 [README](../README.md) · ⬅️ [📮 10 Dossier](10-dossier.md) · [🔒 12 HTTPS with Caddy](12-caddy.md) ➡️

## 🎯 What

[Open WebUI](https://github.com/open-webui/open-webui): a private chat website for your four models, with documents and web search.

## 🔧 Steps

All on 🗄️ **fedorabms**. It needs the network and `llama-api-key` from [chapter 10](10-dossier.md). **[✅ ran here]**

```bash
openssl rand -hex 32 | tr -d '\n' | podman secret create webui-secret-key -
cd ~/fedora-45-homelab/machines/fedorabms/home/.config/containers/systemd
cp open-webui.* ~/.config/containers/systemd/
systemctl --user daemon-reload
systemctl --user start open-webui
```

The file: [`open-webui.container`](../machines/fedorabms/home/.config/containers/systemd/open-webui.container). The first start downloads about 570 MB more, so give it a few minutes.

> [!IMPORTANT]
> **The first account becomes the administrator, and sign-up then closes.** Create yours as soon as HTTPS works ([chapter 12](12-caddy.md)).

> [!NOTE]
> The connection settings in the file count on the **first** start only. After that, change them in Admin Panel → Settings → Connections, for example when you replace the model server's key.

## ✅ Verify

```bash
podman exec open-webui curl -s http://localhost:8080/health
systemctl --user show open-webui -p MemoryMax
```

Expect `{"status":true}` and `MemoryMax=2147483648`.

After you sign in, the model list at the top shows `generalist`, `researcher`, `scientist` and `writer`. Next, give them good instructions: [chapter 13](13-ai-assistants.md).

## ⏪ Undo

```bash
systemctl --user stop open-webui
rm ~/.config/containers/systemd/open-webui.*
systemctl --user daemon-reload
```

## 📚 Sources

- Open WebUI documentation: https://docs.openwebui.com/

🏠 [README](../README.md) · ⬅️ [📮 10 Dossier](10-dossier.md) · [🔒 12 HTTPS with Caddy](12-caddy.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
