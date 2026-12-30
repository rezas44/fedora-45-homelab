# 🔲 Chip design: IIC-OSIC-TOOLS

🏠 [README](../../README.md)

A complete open chip design workshop in one container, made by Johannes Kepler University Linz: Xschem (schematics), ngspice (simulation), Magic and KLayout (layout), Netgen (checks), LibreLane and OpenROAD (digital chips), and the open manufacturing kits SKY130, GF180 and IHP SG13G2.

> **[📖 docs-verified]** Not yet run on this setup.

It is the open counterpart to the Cadence and Synopsys tools used in industry. The ideas are the same: schematic → simulation → layout → DRC → LVS → extraction.

## 🔧 Steps

🖥️ **homeserver.** About 4 GB to download and at least 20 GB on disk. Podman then makes a second copy for your user, so have **40 GB** free on the NVMe.

```bash
df -h /home
git clone --branch 2026.12 --depth 1 https://github.com/iic-jku/IIC-OSIC-TOOLS.git ~/simulation/IIC-OSIC-TOOLS
mkdir -p ~/simulation/designs
```

**At the desktop's own screen:**

```bash
cd ~/simulation/IIC-OSIC-TOOLS
export CONTAINER_ENGINE=podman DOCKER_TAG=2026.12 DESIGNS=$HOME/simulation/designs
./start_x.sh
```

The first start takes several minutes without any output. Don't interrupt it. A terminal opens; everything you save in `/foss/designs` lands in `~/simulation/designs`.

**From the laptop**, as a desktop in the browser:

```bash
cd ~/simulation/IIC-OSIC-TOOLS
export CONTAINER_ENGINE=podman DOCKER_TAG=2026.12 DESIGNS=$HOME/simulation/designs
read -rsp 'Choose a password: ' VNC_PW && export VNC_PW
WEBSERVER_PORT=8081 VNC_PORT=0 ./start_vnc.sh
```

💻 **X1C**

```fish
ssh -N -L 8081:127.0.0.1:8081 homeserver
```

Then open <http://127.0.0.1:8081>.

- Port 8081, because the model server already uses 8080.
- **Always set a password.** The project's default is public. The firewall from [chapter 03](../../docs/03-firewall.md) blocks this port for everyone else as well.

## ✅ Verify

In the container's terminal:

```bash
echo "$PDK"
ngspice --version | head -3
xschem &
```

## 🎓 First project

Work through the project's [analog and mixed-signal tutorial](https://iic-jku.github.io/ihp-sg13g2-ams-chip-template/index.html), then design your own two-stage amplifier: gain, bandwidth, phase margin, layout, LVS. Put it on GitHub with the simulation plots.

## ⏪ Undo

```bash
podman ps -a --format '{{.Names}}' | grep iic-osic
podman image rm docker.io/hpretl/iic-osic-tools:2026.12
```

Remove the listed container first with `podman rm`. Your designs stay in `~/simulation/designs`.

## 📚 Sources

- https://github.com/iic-jku/IIC-OSIC-TOOLS

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
