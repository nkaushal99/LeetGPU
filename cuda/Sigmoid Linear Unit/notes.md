# Sigmoid Linear Unit

- LeetGPU: https://leetgpu.com/challenges/sigmoid-linear-unit
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 0.05 ms · Solved: 2026-12-31

## Notes
- Elementwise SiLU (x * sigmoid(x)): memory-bound at scale, but expf makes it SFU-heavy per element.
- Fully coalesced.
- TODO: __expf intrinsic (fast math) instead of expf; float4 vectorisation.
