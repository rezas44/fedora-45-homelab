# 🔥 gpu-lab: PyTorch on the graphics card

🏠 [README](../../README.md)

For machine learning on simulation data, for example a small network that learns a solar cell's efficiency from a thousand SCAPS runs. This is the kind of work the GTX 1660 SUPER is good at.

> **[📖 docs-verified]** Not yet run on this setup.

## 🔧 Steps

🖥️ **homeserver.** Needs [chapter 08](../../docs/08-podman-gpu.md).

```bash
cd ~/fedora-45-homelab/simulation/gpu-lab
podman build -t localhost/gpu-lab:2026.12 .
systemctl --user stop llama-server
podman run --rm --device nvidia.com/gpu=all -v "$PWD/examples:/work:ro,z" localhost/gpu-lab:2026.12 python gpu_check.py
systemctl --user start llama-server
```

The image is several gigabytes, because PyTorch brings its own CUDA.

## ✅ Verify

The script names the card and prints a small table. Expect the **card** to win clearly for `float32` and the **processor** for `float64`. That is why the DFT and device tools stay on the processor.

## 💡 Using it

- 6 GB is plenty for networks on tabular data. Training is done in seconds to minutes.
- For fewer than about 5,000 rows, try scikit-learn first (it is in [simlab](../simlab/README.md)). A random forest or a Gaussian process often beats a neural network there, and it needs no card.
- Keep a test set that the model never sees, and report the error on that.

## 📚 Sources

- https://pytorch.org/get-started/locally/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
