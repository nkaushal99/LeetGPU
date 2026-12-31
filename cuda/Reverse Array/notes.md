# Reverse Array

- LeetGPU: https://leetgpu.com/challenges/reverse-array
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 0.97 ms · Solved: 2026-12-31

## Notes
- Memory-bound copy: 1 read + 1 write per element, no arithmetic.
- Reads are coalesced; writes go to mirrored addresses — still coalesced within a warp (consecutive threads write consecutive addresses, descending).
- TODO: float4 vectorised copy.
