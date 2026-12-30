# 🎛️ 20 Finish Open WebUI

🏠 [README](../README.md) · ⬅️ [👤 19 Fill in Dossier](19-dossier-profile.md) · [🆘 21 Emergencies](21-emergencies.md) ➡️

## 🎯 What

Every setting in Open WebUI that matters for small local models, from top to bottom.

## 💡 Why

Out of the box, Open WebUI hands each model a long list of tools: calendar, notes, channels, image tools and more. A big cloud model copes with that. A 4B model gets confused, and the list uses up the memory it needs for your text.

The names are those of version 0.14.3. **[📖 docs-verified]**, from its source code

## 🔧 Steps

### 1. Admin Panel → Settings

| Page | Setting | Value | Why |
| --- | --- | --- | --- |
| General | WebUI URL | `https://chat.home.arpa` | links in messages |
| Authentication | Default User Role | `pending` | nobody gets in without you |
| Connections | OpenAI API | one entry: `http://192.168.0.200:8080/v1` | delete any other |
| | Ollama API | off | not used |
| System Model | System Model | **Current Model** | another choice would swap the model on the card for every title |
| | Title Generation | on | |
| | Tags Generation, Follow Up Generation, Autocomplete Generation | off | they cost time after every answer |
| Code Execution | Enable Code Execution, Enable Code Interpreter | off | not needed; use simlab |
| Web Search | see step 2 | | |

### 2. Web Search

Needs SearXNG (`homelab install searxng`).

| Setting | Value |
| --- | --- |
| Web Search | on |
| Web Search Engine | `searxng` |
| Searxng Query URL | `http://searxng:8080/search` |
| Search Result Count | `3` |
| Concurrent Requests | `1` |
| Bypass Embedding and Retrieval | off, so that only the fitting parts of a page are used |

### 3. Your documents

Workspace → Knowledge → **+**. Make two collections:

- **Research:** the thesis, your paper, five to ten key papers
- **Personal:** the CV and the thesis

Use PDFs with real text, not scans. Ten good papers beat a hundred: the model only sees the few passages that fit the question.

### 4. The four assistants

Workspace → Models → **+**, four times. The prompts are your filled-in copy of [`prompts/open-webui.md`](../prompts/open-webui.md).

| | Guide | Researcher | Scientist | Writer |
| --- | --- | --- | --- | --- |
| Base Model | `generalist` | `researcher` | `scientist` | `writer` |
| Knowledge | none | **none** | Research | Personal |
| Advanced Params → Function Calling | Legacy | **Native** | Legacy | Legacy |
| Features: Web Search | available | available, **starts enabled** | off | off |
| Features: Memory, Image Generation, Code Interpreter, Machine | off | off | off | off |
| Builtin Tools | all off | only **Web Search** and **Time & Calculation** | all off | all off |

- **Legacy** hands the fitting passages of your documents to the model before it answers. With **Native**, a model has to ask for them itself, and small ones often forget to.
- The **Researcher** is trained to call a search tool again and again, so it gets Native.
- Its Knowledge stays empty because its searches leave your house.
- Don't touch temperature, top_p and the rest. They are set per model in [`models.ini`](../machines/homeserver/home/.config/llama/models.ini).

### 5. Hide the raw models

Admin Panel → Settings → Models: hide `generalist`, `researcher`, `scientist` and `writer`. The list at the top then shows only your four assistants.

### 6. Save the settings

Admin Panel → Settings → Database → **Export Config**, and Workspace → Models → export. Keep both files with your backups. They hold the server's key, so not in Git.

## ✅ Verify

| Ask | Good answer |
| --- | --- |
| **Researcher:** the deadline of a scholarship you know | it searches, gives the official link, the date is right |
| **Scientist:** a number from your thesis | it quotes the right passage |
| **Scientist:** the built-in voltage of a silicon junction with 10¹⁷ cm⁻³ on both sides | about 0.83 V at 300 K, with units in each step |
| **Writer:** an e-mail to a professor, with one fact left out | it writes `[ADD: …]` and doesn't invent it |

## 💡 Get better answers

- **One task per chat.** Old text in a chat pushes out new text. Start fresh often.
- **Paste the material.** "Summarise this: …" beats "What do you know about …".
- **Say what the result should look like.** "A table with 5 rows: name, deadline, link."
- **Let the Writer check the others.** It comes from a different model family, so it makes different mistakes.
- **If an answer is wrong twice,** change the instruction, not the model.

## 📚 Sources

- Open WebUI: https://docs.openwebui.com/

🏠 [README](../README.md) · ⬅️ [👤 19 Fill in Dossier](19-dossier-profile.md) · [🆘 21 Emergencies](21-emergencies.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
