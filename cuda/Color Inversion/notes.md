# Color Inversion

- LeetGPU: https://leetgpu.com/challenges/color-inversion
- Difficulty: Easy · Language: CUDA · GPU: NVIDIA Tesla T4
- Best timing: 1.38 ms · Solved: 2026-12-31

## Notes
- In-place elementwise image kernel: one thread per RGBA pixel, inverts R/G/B, leaves alpha untouched.
- Memory-bound; consecutive threads touch consecutive 4-byte pixels, so accesses coalesce.
- TODO: load/store each pixel as a single uchar4/uint32 instead of 3 byte accesses; process multiple pixels per thread.
