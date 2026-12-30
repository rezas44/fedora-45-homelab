# 🧪 simlab: DEVSIM, Meep and tmm in JupyterLab

🏠 [README](../../README.md)

One container with a notebook in the browser and three open simulators:

- **DEVSIM 2.13:** drift-diffusion in 1D, 2D and 3D, scripted in Python. The open counterpart to Silvaco.
- **Meep 1.36:** light in any structure (FDTD). The open counterpart to Lumerical.
- **tmm:** exact optics for flat layer stacks, in milliseconds.

> **[🧪 tested]** The package list was installed and all three examples passed on 2026-12-30, outside a container. The container build itself has not been run on this setup yet.

## 🔧 Steps

All on 🖥️ **homeserver**.

**1. Build the image** (about 2 GB, a few minutes)

```bash
cd ~/fedora-45-homelab/simulation/simlab
podman build -t localhost/simlab:2026.12 .
```

**2. A working folder with the examples, and a login token**

```bash
mkdir -p ~/simulation
cp -r examples ~/simulation/
openssl rand -hex 32 | tr -d '\n' | podman secret create jupyter-token -
```

**3. Start it**

```bash
cp quadlet/simlab.container ~/.config/containers/systemd/
systemctl --user daemon-reload
systemctl --user start simlab
```

It doesn't start at boot, so it uses no memory until you want it. The first start takes a minute or two, while Podman prepares the files for your user.

**4. Open it from the laptop.** JupyterLab listens only on homeserver itself. An SSH tunnel brings it to you without a new firewall rule:

💻 **X1C** (leave this window open)

```fish
ssh -N -L 8888:127.0.0.1:8888 homeserver
```

Open <http://127.0.0.1:8888>. For the token, on homeserver:

```bash
podman secret inspect --showsecret --format '{{.SecretData}}' jupyter-token
```

## ✅ Verify

Open a terminal in JupyterLab (File → New → Terminal), or run them from homeserver:

```bash
podman exec -w /work/examples simlab /usr/local/bin/_entrypoint.sh python 01_devsim_diode.py | tail -n 18
podman exec -w /work/examples simlab /usr/local/bin/_entrypoint.sh python 02_meep_thin_film.py
podman exec -w /work/examples simlab /usr/local/bin/_entrypoint.sh python 03_tmm_absorption_per_layer.py
```

Each ends in `PASS`.

| Example | What it shows | Result in the test |
| --- | --- | --- |
| [`01_devsim_diode.py`](examples/01_devsim_diode.py) | I-V curve of a silicon p-n junction, saved as CSV | ideality factor 1.03 |
| [`02_meep_thin_film.py`](examples/02_meep_thin_film.py) | Meep against the exact solution for one film | largest difference 0.012 |
| [`03_tmm_absorption_per_layer.py`](examples/03_tmm_absorption_per_layer.py) | how much light each layer of a stack absorbs | adds up to 100 % |

> [!WARNING]
> The optical constants in example 3 are invented round numbers that only show the method. Use measured values from papers for real work.

## 🩺 If DEVSIM says "Convergence failure!"

During testing, DEVSIM 2.13.1 failed with Intel's MKL library versions 2026.0, 2026.1 and 2026.3, even on DEVSIM's own diode example. It worked with MKL 2025.3 and with OpenBLAS. This image uses OpenBLAS for that reason. Don't add the package `mkl`. To see what is in use:

```python
import devsim
print(devsim.get_parameter(name="info")["math_libraries"])
```

A real convergence failure usually means the step is too large. Raise the voltage in smaller steps.

## 🚀 Faster Meep

Meep's 2D and 3D runs can use several cores, but this build has no MPI. For that, change `pymeep=1.36` in [`environment.yml`](environment.yml) to `pymeep=1.36=mpi_mpich_*`, rebuild, and run `mpirun -np 6 python your_script.py`. **[📖 docs-verified]**

## ⏪ Undo

```bash
systemctl --user stop simlab
rm ~/.config/containers/systemd/simlab.container
systemctl --user daemon-reload
podman image rm localhost/simlab:2026.12
```

## 📚 Sources

- DEVSIM manual: https://devsim.net/
- Meep: https://meep.readthedocs.io/
- tmm: https://pypi.org/project/tmm/
- Optical constants: https://refractiveindex.info/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
