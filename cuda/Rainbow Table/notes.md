# Rainbow Table

- LeetGPU: https://leetgpu.com/challenges/rainbow-table
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 0.23 ms · Solved: 2026-12-31

## Notes
- Compute-bound: each thread runs chain_length sequential xorshift hashes on one value — 1 read + 1 write, all the work in registers.
- The chain is inherently serial per element; parallelism is across elements only.
- TODO: more elements per thread to raise ILP and hide instruction latency.
