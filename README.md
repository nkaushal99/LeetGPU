# 🚀 LeetGPU Solutions & Progress Tracker

🔗 **Profile:** [nkaushal99 on LeetGPU](https://leetgpu.com/nkaushal99) | 🎯 **Challenges:** [LeetGPU Challenges](https://leetgpu.com/challenges)

> **Progress Summary:** 3/152 problems solved (Easy 3/20 · Medium 0/95 · Hard 0/37), all in **CUDA** on NVIDIA Tesla T4. CUDA-only for now; PyTorch versions planned later once the CUDA kernels are solid. Systems software engineer practising GPU kernels — each solution folder also carries `notes.md` with the memory pattern, whether the kernel is memory- or compute-bound, and what to optimise next.

---

### 🧮 Matrix & Linear Algebra
*Core BLAS operations, matrix manipulation, and quantized variations.*

| Problems | CUDA | Best timing |
| :--- | :---: | ---: |
| [Matrix Multiplication](cuda/Matrix%20Multiplication) | ✅ | 919.64 ms |
| [Matrix Transpose](cuda/Matrix%20Transpose) | ✅ | 2.63 ms |
| Matrix Addition | | |
| General Matrix Multiplication (GEMM) | | |
| Dot Product | | |
| Sparse Matrix-Vector Multiplication | | |

### 🧩 Core Algorithms, Memory & Arrays
*Parallel reductions, prefix sums, sorting, and array manipulations.*

| Problems | CUDA | Best timing |
| :--- | :---: | ---: |
| [Vector Addition](cuda/Vector%20Addition) | ✅ | 1.18 ms |
| Reverse Array | | |
| Reduction | | |
| Prefix Sum | | |
| Histogramming | | |

### 🖼️ Convolutions, Image & Signal Processing
*Filtering, FFT, max pooling, and spatial transformations.*

| Problems | CUDA | Best timing |
| :--- | :---: | ---: |
| Color Inversion | | |
| 1D Convolution | | |
| RGB to Grayscale | | |

### 🧠 Deep Learning & Neural Network Layers
*Attention mechanisms, normalizations, activations, and modern LLM kernels — from the systems side: how the kernels work, not the models.*

| Problems | CUDA | Best timing |
| :--- | :---: | ---: |
| Softmax | | |
| RMS Normalization | | |
| Softmax Attention | | |

---

**Related:** [cuda-nbody](https://github.com/nkaushal99/cuda-nbody) — flagship CUDA project, profiled variant by variant with Nsight Compute · [parallel-matrix-engine](https://github.com/nkaushal99/parallel-matrix-engine) — CPU cache/OpenMP/MPI · [Portfolio](https://nkaushal99.github.io/)

*Timings are LeetGPU best accepted submissions on Tesla T4. Local benchmarks (RTX 3050 Laptop, sm_86) are noted separately in each problem's `notes.md`.*
