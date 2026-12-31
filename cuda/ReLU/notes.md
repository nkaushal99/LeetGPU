# ReLU

- LeetGPU: https://leetgpu.com/challenges/relu
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 1.79 ms · Solved: 2026-12-31

## Notes
- Memory-bound elementwise activation: 1 read + 1 write, trivial compute.
- Fully coalesced; the branch compiles to a predicated select (fmaxf would do the same).
- TODO: float4 vectorisation; fuse with the preceding kernel in real workloads.
