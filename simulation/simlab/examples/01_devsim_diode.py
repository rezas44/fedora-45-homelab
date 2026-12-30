"""DEVSIM: forward-bias I-V curve of a 1D silicon p-n junction.

Runs in about a second. Units inside DEVSIM: cm, V, A/cm^2.
The current should grow about 10x for every 60 mV at 300 K (ideal diode, n close to 1).
"""

import csv
import math

import devsim as ds
from devsim.python_packages import simple_physics as sp

DEVICE, REGION, MESH = "diode", "bulk", "mesh"
LENGTH = 1e-4       # 1 um total, junction in the middle (cm)
JUNCTION = LENGTH / 2
DOPING = 1e17       # acceptors on the left, donors on the right (cm^-3)
TEMPERATURE = 300   # K

# 1. Mesh: fine at the junction, coarser at the contacts
ds.create_1d_mesh(mesh=MESH)
ds.add_1d_mesh_line(mesh=MESH, pos=0, ps=1e-6, tag="top")
ds.add_1d_mesh_line(mesh=MESH, pos=JUNCTION, ps=1e-8, tag="mid")
ds.add_1d_mesh_line(mesh=MESH, pos=LENGTH, ps=1e-6, tag="bot")
ds.add_1d_contact(mesh=MESH, name="top", tag="top", material="metal")
ds.add_1d_contact(mesh=MESH, name="bot", tag="bot", material="metal")
ds.add_1d_region(mesh=MESH, material="Si", region=REGION, tag1="top", tag2="bot")
ds.finalize_mesh(mesh=MESH)
ds.create_device(mesh=MESH, device=DEVICE)

# 2. Material parameters, carrier lifetimes and doping
sp.SetSiliconParameters(DEVICE, REGION, TEMPERATURE)
ds.set_parameter(device=DEVICE, region=REGION, name="taun", value=1e-8)
ds.set_parameter(device=DEVICE, region=REGION, name="taup", value=1e-8)
ds.node_model(device=DEVICE, region=REGION, name="Acceptors", equation=f"{DOPING:.6e}*step({JUNCTION:.6e}-x)")
ds.node_model(device=DEVICE, region=REGION, name="Donors", equation=f"{DOPING:.6e}*step(x-{JUNCTION:.6e})")
ds.node_model(device=DEVICE, region=REGION, name="NetDoping", equation="Donors-Acceptors")

# 3. Potential only: a good first guess
sp.CreateSolution(DEVICE, REGION, "Potential")
sp.CreateSiliconPotentialOnly(DEVICE, REGION)
for contact in ds.get_contact_list(device=DEVICE):
    ds.set_parameter(device=DEVICE, name=sp.GetContactBiasName(contact), value=0.0)
    sp.CreateSiliconPotentialOnlyContact(DEVICE, REGION, contact)
ds.solve(type="dc", absolute_error=1.0, relative_error=1e-10, maximum_iterations=30)

# 4. Full drift-diffusion for electrons and holes
for carrier in ("Electrons", "Holes"):
    sp.CreateSolution(DEVICE, REGION, carrier)
for carrier in ("Electrons", "Holes"):
    ds.set_node_values(device=DEVICE, region=REGION, name=carrier, init_from=f"Intrinsic{carrier}")
sp.CreateSiliconDriftDiffusion(DEVICE, REGION)
for contact in ds.get_contact_list(device=DEVICE):
    sp.CreateSiliconDriftDiffusionAtContact(DEVICE, REGION, contact)
ds.solve(type="dc", absolute_error=1e10, relative_error=1e-10, maximum_iterations=30)

# 5. Voltage sweep
rows = []
for step in range(13):
    bias = step * 0.05
    ds.set_parameter(device=DEVICE, name=sp.GetContactBiasName("top"), value=bias)
    ds.solve(type="dc", absolute_error=1e10, relative_error=1e-10, maximum_iterations=30)
    current = sum(
        ds.get_contact_current(device=DEVICE, contact="top", equation=eq)
        for eq in ("ElectronContinuityEquation", "HoleContinuityEquation")
    )
    rows.append((bias, abs(current)))

with open("diode_iv.csv", "w", newline="", encoding="utf-8") as handle:
    writer = csv.writer(handle)
    writer.writerow(["voltage_V", "current_A_per_cm2"])
    writer.writerows(rows)

(v1, i1), (v2, i2) = rows[-3], rows[-1]
ideality = (v2 - v1) / (0.025852 * math.log(i2 / i1))
print("\nV (V)   |J| (A/cm^2)")
for bias, current in rows:
    print(f"{bias:4.2f}   {current:.3e}")
print(f"\nSolver: {ds.get_parameter(name='info')['direct_solver']}")
print(f"Ideality factor between {v1:.2f} and {v2:.2f} V: {ideality:.2f}")
print("PASS" if 1.0 <= ideality <= 2.05 else "CHECK: expected a value between 1 and 2")
