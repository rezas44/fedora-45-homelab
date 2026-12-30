# ✍️ Zotero and LaTeX on the laptop

🏠 [README](../../README.md)

Two research tools that belong on the laptop, not on a server.

## 📖 Zotero: papers and references

Collects papers from the browser with one click and writes the reference list for you. Fedora has no package for it, so it comes from Flathub. **[📖 docs-verified]**

💻 **X1C**

```fish
flatpak install flathub org.zotero.Zotero
```

- Add the **Zotero Connector** to Firefox.
- Add the plugin **Better BibTeX**, then export a collection with "Keep updated". Your LaTeX file then always has the current references.
- Zotero's free account syncs 300 MB of files, enough for around a hundred papers.

## 📄 LaTeX: CV, statements and papers

💻 **X1C**

```fish
sudo dnf install texlive-scheme-medium latexmk
latexmk -pdf cv.tex
```

A missing package has the same name in Fedora: `sudo dnf install 'tex(fontawesome5.sty)'`.

**Why not Overleaf on the server?** Its community version is built for Docker's own tools, needs several gigabytes of memory, and offers one person little over LaTeX and Git on the laptop.

## 📚 Sources

- https://www.zotero.org/support/
- https://docs.fedoraproject.org/en-US/quick-docs/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
