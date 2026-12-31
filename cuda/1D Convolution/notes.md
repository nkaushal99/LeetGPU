# 1D Convolution

- LeetGPU: https://leetgpu.com/challenges/1d-convolution
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 6.70 ms · Solved: 2026-12-31

## Notes
- Stencil pattern: each output reads a sliding window of input — neighbouring threads re-read overlapping input from global memory.
- Kernel (filter) is small and reused by every thread — fits constant memory / registers; input tile + halo in shared memory is the classic fix.
- TODO: shared-memory tiling with halo; constant memory for the filter.
