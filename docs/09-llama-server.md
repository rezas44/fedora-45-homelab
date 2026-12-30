# 🧠 09 Model server

🏠 [README](../README.md) · ⬅️ [🦭 08 Podman with GPU](08-podman-gpu.md) · [📮 10 Dossier](10-dossier.md) ➡️

## 🎯 What

One server that offers four models by name and keeps one of them on the card at a time.

## 💡 Why

- The card has 6 GB, enough for one 4B model with a long text. **Router mode** loads the model an app asks for and drops the last one.
- After 10 idle minutes it frees the card for games and simulations.

## 🔧 Steps

All on 🖥️ **homeserver**.

### 1. A key for the server

**[✅ ran here]**

```bash
openssl rand -hex 32 | tr -d '\n' | podman secret create llama-api-key -
```

> [!CAUTION]
> Never paste a key into a chat, an issue or a file in this repository. If it happens, make a new one with `podman secret create --replace` and restart the apps that use it.

### 2. The files

```bash
cd ~/fedora-45-homelab/machines/homeserver/home/.config
mkdir -p ~/.config/llama ~/.config/containers/systemd
cp llama/models.ini ~/.config/llama/
cp containers/systemd/llama-server.container ~/.config/containers/systemd/
```

- [`models.ini`](../machines/homeserver/home/.config/llama/models.ini): the four models and their settings
- [`llama-server.container`](../machines/homeserver/home/.config/containers/systemd/llama-server.container): the service

### 3. Start

```bash
podman pull ghcr.io/ggml-org/llama.cpp:server-cuda-b13409
systemctl --user daemon-reload
systemctl --user start llama-server
```

## ✅ Verify

```bash
curl -s http://127.0.0.1:8080/health
KEY=$(podman secret inspect --showsecret --format '{{.SecretData}}' llama-api-key)
curl -s http://127.0.0.1:8080/v1/chat/completions -H "Authorization: Bearer $KEY" -H 'Content-Type: application/json' -d '{"model":"generalist","messages":[{"role":"user","content":"Say hello in five words."}]}'
unset KEY
nvidia-smi --query-gpu=memory.used --format=csv
```

Expect `{"status":"ok"}`, an answer, and around 4 GB in use. Change `generalist` to try the others. The first load takes 3 to 16 seconds from a hard disk.

Measured on this machine:

| Model | Speed | Card memory (with the desktop) |
| --- | ---: | ---: |
| generalist | 74.5 tokens/s | 4147 MiB |
| researcher | 74.8 tokens/s | 4159 MiB |
| scientist | 73.1 tokens/s | 4169 MiB |
| writer | 63.9 tokens/s | 3279 MiB |

## 🩺 If it doesn't start

```bash
journalctl --user -u llama-server -n 50 --no-pager
```

- **Exit code 126, `lost+found`, permission denied:** the model folder is mounted with `:z`. Remove that, and set the label as in [chapter 07](07-model-disk.md), step 4.
- **Answers are nonsense or run on the processor:** stay on the `server-cuda` image (CUDA 12). Both were reported for CUDA 13 builds.

## ⏪ Undo

```bash
systemctl --user stop llama-server
rm ~/.config/containers/systemd/llama-server.container
systemctl --user daemon-reload
```

## 📚 Sources

- llama.cpp server: https://github.com/ggml-org/llama.cpp/tree/master/tools/server
- llama.cpp container images: https://github.com/ggml-org/llama.cpp/blob/master/docs/docker.md

🏠 [README](../README.md) · ⬅️ [🦭 08 Podman with GPU](08-podman-gpu.md) · [📮 10 Dossier](10-dossier.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
