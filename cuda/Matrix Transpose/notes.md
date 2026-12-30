# Matrix Transpose

- LeetGPU: https://leetgpu.com/challenges/matrix-transpose
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 2.63 ms · Solved: 2026-12-30

## Notes
- Naive kernel: reads coalesced, writes strided (`output[col * rows + row]`) — write side wastes memory transactions.
- TODO: shared-memory tile transpose with +1 padding to avoid bank conflicts, so both reads and writes coalesce.
