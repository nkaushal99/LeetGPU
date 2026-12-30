# Matrix Multiplication

- LeetGPU: https://leetgpu.com/challenges/matrix-multiplication
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 919.64 ms · Solved: 2026-12-30

## Notes
- Naive kernel: every thread re-reads a full row of A and column of B from global memory; B access is strided by N.
- ⚠️ Latent bug: `blocksPerGrid.x` is computed from `K`, should be `N` (columns of C). Passes when K >= N / square tests; would miss columns when K < N.
- Optimisation ladder to try: shared-memory tiling → float4 loads → register blocking → double buffering. This is the GEMM write-up candidate.
