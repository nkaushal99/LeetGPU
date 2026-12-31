# Leaky ReLU

- LeetGPU: https://leetgpu.com/challenges/leaky-relu
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 2.32 ms · Solved: 2026-12-31

## Notes
- Memory-bound elementwise activation, same shape as ReLU with a scaled negative branch.
- Fully coalesced; branch is predicated, no warp divergence cost beyond the multiply.
- TODO: float4 vectorisation.
