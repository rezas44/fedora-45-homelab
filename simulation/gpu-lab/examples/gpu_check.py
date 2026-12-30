"""Is the graphics card worth using? Measures it against the processor.

float32 is what neural networks and most FDTD codes use.
float64 is what Quantum ESPRESSO, DEVSIM and SPICE need.
Gaming cards are built for float32: their float64 speed is cut to 1/32.
"""

import time

import torch

SIZE = 3000     # matrix size; needs about 220 MB in float64
REPEATS = 5


def gflops(device, dtype):
    a = torch.rand(SIZE, SIZE, device=device, dtype=dtype)
    b = torch.rand(SIZE, SIZE, device=device, dtype=dtype)
    a @ b                                   # warm-up
    if device == "cuda":
        torch.cuda.synchronize()
    start = time.perf_counter()
    for _ in range(REPEATS):
        a @ b
    if device == "cuda":
        torch.cuda.synchronize()
    return 2 * SIZE**3 * REPEATS / (time.perf_counter() - start) / 1e9


if not torch.cuda.is_available():
    raise SystemExit("CHECK: PyTorch cannot see the card. Did you pass --device nvidia.com/gpu=all ?")

print(f"PyTorch {torch.__version__}, card: {torch.cuda.get_device_name(0)}")
free, total = torch.cuda.mem_get_info()
print(f"Card memory: {free / 2**30:.1f} of {total / 2**30:.1f} GiB free\n")

print(f"{'':10s}{'processor':>12s}{'card':>12s}")
for name, dtype in (("float32", torch.float32), ("float64", torch.float64)):
    cpu, gpu = gflops("cpu", dtype), gflops("cuda", dtype)
    winner = "card" if gpu > cpu else "processor"
    print(f"{name:10s}{cpu:9.0f} GF{gpu:9.0f} GF   -> use the {winner}")
