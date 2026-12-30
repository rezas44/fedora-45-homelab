# 🌗 SIMsalabim

🏠 [README](../../README.md)

An open drift-diffusion simulator from the University of Groningen, made for thin-film devices such as organic and perovskite solar cells. Unlike SCAPS it includes **moving ions**, the cause of hysteresis in perovskites, and it runs natively on Linux.

> **[📖 docs-verified]** Not yet run on this setup.

- **SimSS:** steady state, for J-V curves
- **ZimT:** changes over time

## 🔧 Steps

🖥️ **homeserver**

```bash
sudo dnf install fpc git
mkdir -p ~/simulation
git clone --branch v5.37 --depth 1 https://github.com/kostergroup/SIMsalabim.git ~/simulation/SIMsalabim
cd ~/simulation/SIMsalabim/SimSS
fpc simss
./simss
```

`fpc` is the Pascal compiler. A warning about `link.res` is normal.

## ✅ Verify

The run ends without an error and writes new `.dat` files:

```bash
ls -t | head
```

## 💡 Using it

- The device is described in `simulation_setup.txt`, with one file per layer. Work on copies.
- Any value can be changed on the command line, which makes parameter sweeps easy. The manual in `Docs` lists them.
- A good first study: the same cell in SCAPS and in SimSS without ions. Once they agree, switch the ions on.

## 📚 Sources

- https://github.com/kostergroup/SIMsalabim

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
