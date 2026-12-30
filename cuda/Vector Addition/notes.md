# Vector Addition

- LeetGPU: https://leetgpu.com/challenges/vector-addition
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 1.18 ms · Solved: 2026-12-29

## Notes
- Memory-bound: 2 reads + 1 write per element, 1 FLOP — arithmetic intensity ~0.08 FLOP/byte. Performance = bandwidth.
- Access is fully coalesced: consecutive threads touch consecutive floats.
- TODO: float4 vectorised loads (4 elements/thread) to cut instruction count; grid-stride loop.
