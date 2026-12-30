# ☀️ SCAPS-1D

🏠 [README](../../README.md)

The solar cell simulator most perovskite papers use, from Ghent University. A Windows program.

> **[📖 docs-verified]** Not yet run on this setup. The makers support Windows only. A research group has published how they run it under Wine on Linux, linked below.

## 📥 Get it

There is no public download. You ask its author, Marc Burgelman, by e-mail. The address and the details to include (your name, institute and supervisor) are on [the SCAPS page](https://scaps.elis.ugent.be/). It is free for solar cell research. Its conditions:

- don't pass it on to others, so **never put it in this repository**
- cite it in every publication

## 🔧 Try Wine first

🖥️ **homeserver**, at its own screen. Wine runs Windows programs without Windows. Give SCAPS a separate folder, so nothing else is affected:

```bash
sudo dnf install wine
export WINEPREFIX=~/.local/share/wine-scaps
wineboot --init
cd ~/Downloads
wine scaps3311.exe
```

Use the name of the file you received. After the installation:

```bash
find ~/.local/share/wine-scaps -iname 'scaps*.exe'
```

shows where the program is. Start it with `wine` and that path, from its own folder, because it looks for its data files next to itself.

## ✅ Verify

Load one of the example cells that come with SCAPS, calculate its J-V curve, and compare Voc, Jsc, FF and efficiency with the same file on a Windows PC. They should match to the last digit shown. If they don't, or if windows stay empty, use the fallback.

## 🪟 Fallback: a small Windows VM

Follow the [virtual machine chapter](https://github.com/rezas44/fedora-45-kde-setup/blob/main/docs/13-kvm.md) of the laptop guide on the desktop: 2 cores, 4 GB of memory, 40 GB of disk. This always works, and needs a Windows licence.

## 💡 Good habits

- Keep each cell's `.def` file in Git with a note of where every parameter comes from.
- SCAPS is one-dimensional and has no moving ions. For hysteresis in perovskites, look at [SIMsalabim](../simsalabim/README.md).
- An efficiency above the detailed-balance limit for that band gap means a wrong parameter, not a discovery.

## 📚 Sources

- SCAPS: https://scaps.elis.ugent.be/
- SCAPS under Wine, from a research group: https://github.com/PV-Lab/pv_bayes

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
