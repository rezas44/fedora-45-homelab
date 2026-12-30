# 🤖 13 AI assistants

🏠 [README](../README.md) · ⬅️ [🔒 12 HTTPS with Caddy](12-caddy.md) · [🛟 14 Backups](14-backups.md) ➡️

## 🎯 What

Turn the four raw models into four assistants with fixed instructions.

## 💡 Why

Small models follow a few clear rules well and get lost in long ones. A good fixed instruction does more for the answers than changing the model.

## 🔧 Steps

### 1. Fill in the facts about you

The texts are in [`prompts/`](../prompts/README.md). They contain fields such as `<YOUR DEGREE>`. Copy the files to a folder **outside** this repository and fill them in there, so your grades and scores are never published:

💻 **X1C**

```fish
cp -r ~/Projects/fedora-45-homelab/prompts ~/my-prompts
micro ~/my-prompts/open-webui.md
```

### 2. Put them into the apps

- **Open WebUI:** [chapter 20](20-open-webui-setup.md) goes through every setting.
- **Dossier:** Settings → Prompts, with the texts from [`dossier.md`](../prompts/dossier.md). [Chapter 19](19-dossier-profile.md) has the rest.

### 3. Use them as a team

The card holds one model at a time, so hand the work over:

| Task | Order |
| --- | --- |
| Find a professor and write to them | Researcher → Writer |
| Understand a paper | Researcher → Scientist → Guide |
| Statement of purpose | Guide (outline) → Writer → you |
| A simulation result looks odd | Scientist → Guide |

Start each hand-over with: *"Here is the previous answer. Your job is …"*

> [!NOTE]
> These are 4B models. They are useful helpers and they do make mistakes. Check every deadline, number and claim before you send anything.

## 📚 Sources

- Open WebUI: https://docs.openwebui.com/

🏠 [README](../README.md) · ⬅️ [🔒 12 HTTPS with Caddy](12-caddy.md) · [🛟 14 Backups](14-backups.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
