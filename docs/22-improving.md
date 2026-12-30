# 🌱 22 Improving safely

🏠 [README](../README.md) · ⬅️ [🆘 21 Emergencies](21-emergencies.md)

## 🎯 What

A way to try new things without breaking what works.

## 💡 The three rules

1. **Collect, don't build.** A new idea goes into a list first. Most lose their shine within two weeks.
2. **One change a month.** On the monthly day, take the idea that would save you the most time.
3. **Always a way back.** Backup before, one change, check after, commit.

## 🔧 The list

💻 **X1C.** Not in the repository, because it is about you:

```fish
micro ~/homelab-ideas.md
```

One line per idea: *what bothered me, what might fix it, how often it happens.* On the monthly day, delete everything that bothered you only once.

## 🔧 A change, step by step

1. 🗄️ `homelab` says "everything works". Never build on something broken.
2. 🗄️ `homelab backup`
3. 💻 Change the file in the repository. **One** thing.
4. 💻 `bash tools/deploy.sh`
5. 🗄️ `homelab update <app>` or `homelab install <app>`
6. Use it for a week.
7. 💻 Works: `git commit -am "What and why"`, `git push`. Doesn't: `homelab rollback <app>`, and `git checkout .` on the laptop.

The commit messages become your diary. In a year they tell you why something is the way it is.

## 🧠 A better model

New small models appear every month. A model is better if it is better **for you**, so test it on your own work:

1. Keep five questions with answers you know, one per task. For example: one posting for Dossier, one physics problem, one e-mail, one search, one summary.
2. Put the new file into `/srv/models`. It must be a `.gguf` of at most about 4.5 GB.
3. Add a section to `models.ini` in the repository, copied from a similar model, with the values its page recommends. Give it a new name. Then `bash tools/deploy.sh`, and on 🖥️ homeserver:

```bash
cp ~/fedora-45-homelab/machines/homeserver/home/.config/llama/models.ini ~/.config/llama/
systemctl --user restart llama-server
```

4. Ask all five questions of the old and the new one.
5. Better in at least three: change the base model of the assistant. Otherwise delete the file.

## 🛒 If you spend money, in this order

| | Why | What it changes |
| --- | --- | --- |
| 1 | a clock battery, a small UPS | no more trouble after power cuts |
| 2 | a new disk for data | the two old ones have had errors |
| 3 | 16 GB more memory for the desktop | bigger simulations, larger models partly in memory |
| 4 | a used graphics card with 12 GB or more | much better models. Only once the small ones really hold you back |

## 📏 Is it worth it?

Every three months, answer honestly:

- How many applications, papers or simulations came out of this?
- How many hours went into the servers?
- What did I not open once? **Remove it.**

If the second number is bigger than the first deserves, freeze for another three months.

🏠 [README](../README.md) · ⬅️ [🆘 21 Emergencies](21-emergencies.md)

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
