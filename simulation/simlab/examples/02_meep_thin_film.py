"""Meep against theory: transmission through one thin film.

A 500 nm film (n = 2.3) in air. Meep solves Maxwell's equations on a grid;
the transfer-matrix method (tmm) is exact for flat layers. They should agree
to about 0.02. Flat layers alone never need FDTD: use tmm for them, and Meep
once there is texture, a grating or a nanoparticle.
"""

import meep as mp
import numpy as np
import tmm

INDEX, THICKNESS = 2.3, 0.5        # refractive index, um
WAVE_MIN, WAVE_MAX = 0.4, 0.8      # um
RESOLUTION = 200                   # grid points per um
PML, PAD = 1.0, 2.0

cell = mp.Vector3(0, 0, THICKNESS + 2 * (PML + PAD))
fmin, fmax = 1 / WAVE_MAX, 1 / WAVE_MIN
fcen, width = (fmin + fmax) / 2, fmax - fmin


def transmitted_flux(geometry):
    sim = mp.Simulation(
        cell_size=cell,
        dimensions=1,
        resolution=RESOLUTION,
        boundary_layers=[mp.PML(PML)],
        geometry=geometry,
        sources=[mp.Source(mp.GaussianSource(fcen, fwidth=width), component=mp.Ex,
                           center=mp.Vector3(0, 0, -cell.z / 2 + PML + 0.2))],
    )
    end = mp.Vector3(0, 0, cell.z / 2 - PML - 0.2)
    monitor = sim.add_flux(fcen, width, 41, mp.FluxRegion(center=end))
    sim.run(until_after_sources=mp.stop_when_fields_decayed(20, mp.Ex, end, 1e-6))
    return np.array(mp.get_flux_freqs(monitor)), np.array(mp.get_fluxes(monitor))


mp.verbosity(0)
film = [mp.Block(size=mp.Vector3(mp.inf, mp.inf, THICKNESS), material=mp.Medium(index=INDEX))]
freqs, reference = transmitted_flux([])
_, through_film = transmitted_flux(film)

meep_t = through_film / reference
exact_t = np.array([tmm.coh_tmm("s", [1, INDEX, 1], [np.inf, THICKNESS, np.inf], 0, 1 / f)["T"] for f in freqs])

print("wavelength (nm)   Meep     exact")
for f, a, b in list(zip(freqs, meep_t, exact_t))[::8]:
    print(f"{1000 / f:10.0f}      {a:6.3f}   {b:6.3f}")
worst = np.max(np.abs(meep_t - exact_t))
print(f"\nLargest difference: {worst:.3f}")
print("PASS" if worst < 0.03 else "CHECK: raise RESOLUTION")
