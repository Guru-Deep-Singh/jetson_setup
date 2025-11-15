## Note: Writen my LLM

import time
import torch
import torch_tensorrt as trt

# --------------------------------------------------
# MODEL: Example ConvNet (you can replace with yours)
# --------------------------------------------------
model = torch.nn.Sequential(
    torch.nn.Conv2d(3, 32, 3, padding=1),
    torch.nn.ReLU(),
    torch.nn.Conv2d(32, 64, 3, padding=1),
    torch.nn.ReLU(),
).eval().cuda()

# Input
x = torch.randn(1, 3, 224, 224).cuda()

# Convert both model AND input to FP16
model = model.half()
x = x.half()

# --------------------------------------------------
# Benchmark helper
# --------------------------------------------------
def benchmark(model, inp, iters=100):
    for _ in range(10):
        model(inp)
    torch.cuda.synchronize()

    start = time.time()
    for _ in range(iters):
        model(inp)
    torch.cuda.synchronize()

    return (time.time() - start) / iters * 1000.0  # ms


# --------------------------------------------------
# Torch-TensorRT Compilation
# --------------------------------------------------
trt_model = trt.compile(
    model,
    inputs=[trt.Input(x.shape, dtype=trt.dtype.half)],
    enabled_precisions={trt.dtype.half},
)

# --------------------------------------------------
# Benchmark both
# --------------------------------------------------
pytorch_ms = benchmark(model, x)
trt_ms = benchmark(trt_model, x)

print("\n=== RESULTS ===")
print(f"PyTorch FP16 latency:   {pytorch_ms:.3f} ms")
print(f"TensorRT FP16 latency:  {trt_ms:.3f} ms")
print(f"Speedup: {pytorch_ms / trt_ms:.2f}x")
