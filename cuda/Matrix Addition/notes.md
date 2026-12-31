# Matrix Addition

- LeetGPU: https://leetgpu.com/challenges/matrix-addition
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 0.80 ms · Solved: 2026-12-31

## Notes
- Memory-bound elementwise: 2 reads + 1 write per element, 1 FLOP — same shape as Vector Addition, matrix is just flattened to N elements.
- Fully coalesced reads and writes.
- TODO: float4 vectorised loads/stores; grid-stride loop.
