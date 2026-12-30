"""tmm: how much light each layer of a stack absorbs.

The stack and the optical constants below are MADE-UP round numbers that only
show the method. Replace them with measured n and k from published papers
before you draw any conclusion.
"""

import numpy as np
import tmm

# name, n + ik at 550 nm, thickness in nm (inf = outside the stack)
STACK = [
    ("air", 1.0, np.inf),
    ("front contact", 1.9 + 0.005j, 150),
    ("absorber 1", 2.4 + 0.30j, 150),
    ("absorber 2", 2.5 + 0.20j, 250),
    ("absorber 3", 2.6 + 0.15j, 400),
    ("back metal", 0.4 + 2.6j, 100),
    ("air", 1.0, np.inf),
]
WAVELENGTH = 550  # nm

names, index, thickness = zip(*STACK)
result = tmm.coh_tmm("s", index, thickness, 0, WAVELENGTH)
absorbed = tmm.absorp_in_each_layer(result)

for name, share in zip(names[1:-1], absorbed[1:-1]):
    print(f"{name:14s} {100 * share:5.1f} %")
print(f"{'reflected':14s} {100 * result['R']:5.1f} %")
print(f"{'transmitted':14s} {100 * result['T']:5.1f} %")
total = result["R"] + result["T"] + sum(absorbed[1:-1])
print(f"\nSum: {100 * total:.2f} %")
print("PASS" if abs(total - 1) < 1e-9 else "CHECK: the light does not add up to 100 %")
