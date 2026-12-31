# Matrix Copy

- LeetGPU: https://leetgpu.com/challenges/matrix-copy
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 0.59 ms · Solved: 2026-12-31

## Notes
- Memory-bound 2D copy with a 16x16 thread block; coalesced along columns (threadIdx.x maps to col).
- Pure bandwidth test — the floor for any kernel that touches the whole matrix.
- TODO: flatten to 1D + float4; 2D indexing buys nothing for a copy.
