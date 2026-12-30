# 🔬 Simulation tools

🏠 [README](../README.md)

Tools for semiconductor devices, materials, optics and chip design on 🖥️ **homeserver**. Each folder stands alone.

| | Folder | Tool | For | Runs on | Checked |
| :---: | --- | --- | --- | --- | --- |
| 🧪 | [`simlab`](simlab/README.md) | DEVSIM, Meep, tmm, JupyterLab | device physics, optics, thin films, plots | processor | 🧪 packages and examples tested |
| ⚛️ | [`quantum-espresso`](quantum-espresso/README.md) | Quantum ESPRESSO | materials from first principles (DFT) | processor | 🧪 example tested with 7.6 |
| ☀️ | [`scaps`](scaps/README.md) | SCAPS-1D | solar cells, the standard in papers | processor | 📖 |
| 🌗 | [`simsalabim`](simsalabim/README.md) | SIMsalabim | perovskite cells with moving ions, native on Linux | processor | 📖 |
| 🔲 | [`chip-design`](chip-design/README.md) | IIC-OSIC-TOOLS | circuits and chip layout, from schematic to GDS | processor | 📖 |
| 🔥 | [`gpu-lab`](gpu-lab/README.md) | PyTorch | machine learning on simulation data | **graphics card** | 📖 |
| ⚡ | [`gpu-fdtd`](gpu-fdtd/README.md) | gpmeep, TorchFDTD | faster optics, experimental | **graphics card** | 📖 |

**Start with `simlab`.** It covers most of what a device-physics project needs.

## ⚡ Which of them should use the graphics card?

The deciding question is the number format:

- **Single precision (FP32)**, about 7 digits: neural networks and most optics codes. Gaming cards are built for this.
- **Double precision (FP64)**, about 16 digits: DFT, drift-diffusion and circuit simulation. Electron densities range over 20 orders of magnitude, and 7 digits can't hold that. NVIDIA cuts gaming cards to 1/32 of their speed here.

Theoretical peak of this machine:

| | FP32 | FP64 |
| --- | ---: | ---: |
| GTX 1660 SUPER | 5,027 GFLOPS | **157 GFLOPS** |
| Ryzen 5 3600 (6 cores, 4.0 GHz) | 768 GFLOPS | **384 GFLOPS** |

So for double precision the processor is the faster chip in this PC, and it has 16 GB to work with, not 6.

| Tool | Graphics card support | Use it here? |
| --- | --- | --- |
| Quantum ESPRESSO | yes, officially, when built with NVIDIA's HPC SDK | **No.** FP64, and 6 GB is too little for most cells. Use a university cluster for that |
| DEVSIM | its manual names only processor solvers (MKL Pardiso, UMFPACK) | No |
| Meep | official version: no. Uses several processor cores through MPI | the fork gpmeep adds it in FP32: [try it](gpu-fdtd/README.md) once a run takes more than minutes |
| ngspice | an old experiment (CUSPICE, from version 27, few device models) | No |
| SCAPS-1D, SIMsalabim | none, and a run takes seconds | No |
| IIC-OSIC-TOOLS | the design flow runs on the processor | No |
| PyTorch | yes | **Yes** |

Measure it yourself with [`gpu_check.py`](gpu-lab/examples/gpu_check.py).

> [!IMPORTANT]
> The AI models and a GPU simulation don't fit on the card together. First: `systemctl --user stop llama-server`

## 🎓 Licensed software

Silvaco TCAD and Ansys Lumerical need a licence. Use them only through a university or an official student offer. DEVSIM and Meep cover much of the same ground, and what you learn with them carries over.

## 🚀 Two projects that show skill

1. **SCAPS against DEVSIM.** Take one perovskite cell, use the same parameters in both, plot both J-V curves and explain the differences. Publish the notebook. Good for research applications.
2. **A two-stage amplifier in an open process.** Schematic, simulation, layout and checks with IIC-OSIC-TOOLS. Good for chip design trainee jobs.

## 📚 Sources

- Quantum ESPRESSO user guide (GPU builds): https://www.quantum-espresso.org/Doc/user_guide_PDF/user_guide.pdf
- DEVSIM solvers: https://devsim.net/solver.html
- CUSPICE: https://ngspice.sourceforge.io/cuspice.html

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
