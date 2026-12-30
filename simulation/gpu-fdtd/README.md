# ⚡ Optics on the graphics card (experimental)

🏠 [README](../../README.md)

Two young projects run FDTD on NVIDIA cards. FDTD works well in single precision, so this card can help here.

> [!WARNING]
> **Nothing on this page has been run on this setup.** Both projects are months old and mostly the work of one person. Run them in a container, and check a first result against [Meep in simlab](../simlab/README.md) before you believe it.

## When is it worth it?

Not for flat layers: `tmm` solves those exactly in milliseconds. Not for 1D or small 2D runs, where starting the card costs more than it saves. It pays off in 3D, for textured surfaces, gratings and nanoparticles.

## 1️⃣ gpmeep: the same scripts as Meep

A fork of Meep that keeps its Python commands, so your simlab scripts should work unchanged.

- Version with a ready package: **1.1.0**. Newer ones must be compiled.
- Built for cards from the GTX 10 series on. Its author has tested it on an RTX 3090 Ti only.
- Single precision only. Custom material classes don't run on the card.

🖥️ **homeserver.** Get the source, and from the [release page](https://github.com/iverydj/gpmeep-releases/releases/tag/v1.1.0) the `.conda` file with its `.sha256` file. Put both in `~/simulation/gpmeep/downloads`.

```bash
mkdir -p ~/simulation/gpmeep/downloads
git clone --branch v1.1.0 https://github.com/iverydj/gpmeep-releases.git ~/simulation/gpmeep/source
systemctl --user stop llama-server
podman run --rm -it --device nvidia.com/gpu=all -v ~/simulation/gpmeep:/work:z -w /work/source docker.io/library/debian:13 bash
```

Inside the container, follow the project's own `doc/docs/GPMEEP_INSTALLATION.md` for that version, with `--prefix /work/env` and `--mode gpu1 --gpu-devices 0`. Its self-check compares the card with the processor. Go on only if that passes.

In your script:

```python
import meep as mp
mp.gpu.set_backend("cuda")
```

## 2️⃣ TorchFDTD: a new program with a browser workbench

- MIT licence, single and double precision, periodic boundaries, dispersive materials
- Its author reports runs about 30 times faster than Meep on 4 cores, measured on an RTX 3060. This card is slower, and nobody has published numbers for it.
- Its scripts look different from Meep's.

Start from [the project's page](https://pypi.org/project/torchfdtd/).

## 📚 Sources

- https://github.com/iverydj/gpmeep-releases
- https://pypi.org/project/torchfdtd/
- FDTDX, a third option built on JAX: https://joss.theoj.org/papers/10.21105/joss.08912

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
