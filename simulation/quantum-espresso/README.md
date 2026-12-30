# ⚛️ Quantum ESPRESSO

🏠 [README](../../README.md)

Calculates a material's structure, bands and density of states from quantum mechanics. Fedora packages it, so no container is needed.

> **[🧪 tested]** The example ran with Quantum ESPRESSO 7.6 in a test environment. Fedora 45 ships 7.5; the installation below is **[📖 docs-verified]**.

## 🔧 Steps

All on 🖥️ **homeserver**.

**1. Install**

```bash
sudo dnf install quantum-espresso-openmpi environment-modules
```

Open a new terminal, then load MPI, which lets several cores work together. Do this in every new terminal:

```bash
module load mpi/openmpi-x86_64
which pw.x
```

Expect `/usr/lib64/openmpi/bin/pw.x`.

**2. A silicon calculation**

Every element needs a **pseudopotential** file. This one comes from Quantum ESPRESSO's own repository:

```bash
mkdir -p ~/simulation/silicon/pseudo
cd ~/simulation/silicon
cp ~/fedora-45-homelab/simulation/quantum-espresso/examples/si.scf.in .
curl -fL -o pseudo/Si_ONCV_PBE-1.1.upf https://raw.githubusercontent.com/QEF/q-e/qe-7.5/QEHeat/examples/pseudo/Si_ONCV_PBE-1.1.upf
sha256sum pseudo/Si_ONCV_PBE-1.1.upf
```

Expected SHA256: `d66fa1bb73367f9a2fc34286ecd0876fa1c8c79b25f3b12b30b5b8dc2164148c`

```bash
export OMP_NUM_THREADS=1
mpirun -np 6 pw.x -in si.scf.in > si.scf.out
grep -E '^!|convergence has|JOB DONE' si.scf.out
```

## ✅ Verify

```text
!    total energy              =     -15.76572068 Ry
     convergence has been achieved in   6 iterations
   JOB DONE.
```

The last digits may differ slightly. It takes a second or two.

## 💡 Good habits

- `OMP_NUM_THREADS=1` with one process per real core (6 here) is the right start. Without it, 6 processes each start several threads and slow each other down.
- Before you trust a number, repeat it with a higher `ecutwfc` and more k-points until it stops changing. Every reviewer asks for this.
- PBE underestimates band gaps, often by 30 to 50 %. Don't put a PBE gap into a solar cell simulation.
- 16 GB of memory is enough for cells of about 20 to 40 atoms. For larger ones use a cluster.
- Good pseudopotential sets: [SSSP](https://www.materialscloud.org/discover/sssp) and [PseudoDojo](http://www.pseudo-dojo.org/).

**Graphics card:** supported by the project, not worth it on this card. The reasons are in the [overview](../README.md).

## ⏪ Undo

```bash
sudo dnf remove quantum-espresso-openmpi
```

## 📚 Sources

- pw.x input: https://www.quantum-espresso.org/Doc/INPUT_PW.html
- Fedora package: https://packages.fedoraproject.org/pkgs/quantum-espresso/quantum-espresso-openmpi/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
