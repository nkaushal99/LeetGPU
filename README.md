# 🚀 LeetGPU Solutions & Progress Tracker

🔗 **Profile:** [nkaushal99 on LeetGPU](https://leetgpu.com/nkaushal99) | 🎯 **Challenges:** [LeetGPU Challenges](https://leetgpu.com/challenges)

> **Progress Summary:** 19/161 problems solved (Easy 19/23 · Medium 0/101 · Hard 0/37), all in **CUDA** on NVIDIA Tesla T4. Systems software engineer practising GPU kernels — each solution folder also carries `notes.md` with the memory pattern, whether the kernel is memory- or compute-bound, and what to optimise next.

---

### 🧮 Matrix & Linear Algebra
*Core BLAS operations, matrix manipulation, and quantized variations.*

| Problems | CUDA | Best timing |
| :--- | :---: | ---: |
| [Matrix Multiplication](cuda/Matrix%20Multiplication) | ✅ | 696.23 ms |
| [Matrix Transpose](cuda/Matrix%20Transpose) | ✅ | 2.63 ms |
| [Matrix Addition](cuda/Matrix%20Addition) | ✅ | 0.80 ms |
| [Matrix Copy](cuda/Matrix%20Copy) | ✅ | 0.59 ms |
| General Matrix Multiplication (GEMM) | | |
| Dot Product | | |
| Sparse Matrix-Vector Multiplication | | |

### 🧩 Core Algorithms, Memory & Arrays
*Parallel reductions, prefix sums, sorting, and array manipulations.*

| Problems | CUDA | Best timing |
| :--- | :---: | ---: |
| [Vector Addition](cuda/Vector%20Addition) | ✅ | 1.18 ms |
| [Reverse Array](cuda/Reverse%20Array) | ✅ | 0.97 ms |
| [Rainbow Table](cuda/Rainbow%20Table) | ✅ | 0.23 ms |
| [Value Clipping](cuda/Value%20Clipping) | ✅ | 0.04 ms |
| [Interleave Arrays](cuda/Interleave%20Arrays) | ✅ | 2.39 ms |
| Reduction | | |
| Prefix Sum | | |
| Histogramming | | |

### 🖼️ Convolutions, Image & Signal Processing
*Filtering, FFT, max pooling, and spatial transformations.*

| Problems | CUDA | Best timing |
| :--- | :---: | ---: |
| [Color Inversion](cuda/Color%20Inversion) | ✅ | 1.38 ms |
| [1D Convolution](cuda/1D%20Convolution) | ✅ | 6.70 ms |
| [RGB to Grayscale](cuda/RGB%20to%20Grayscale) | ✅ | 0.76 ms |

### 🧠 Deep Learning & Neural Network Layers
*Attention mechanisms, normalizations, activations, and modern LLM kernels — from the systems side: how the kernels work, not the models.*

| Problems | CUDA | Best timing |
| :--- | :---: | ---: |
| Softmax | | |
| RMS Normalization | | |
| Softmax Attention | | |
| [ReLU](cuda/ReLU) | ✅ | 1.79 ms |
| [Leaky ReLU](cuda/Leaky%20ReLU) | ✅ | 2.32 ms |
| [Sigmoid Linear Unit](cuda/Sigmoid%20Linear%20Unit) | ✅ | 0.05 ms |
| [Swish-Gated Linear Unit](cuda/Swish-Gated%20Linear%20Unit) | ✅ | 0.05 ms |
| [Gaussian Error Gated Linear Unit](cuda/Gaussian%20Error%20Gated%20Linear%20Unit) | ✅ | 0.08 ms |
| [Sigmoid Activation](cuda/Sigmoid%20Activation) | ✅ | 1.66 ms |
| [GELU Activation](cuda/GELU%20Activation) | ✅ | 1.64 ms |

---

**Related:** [cuda-nbody](https://github.com/nkaushal99/cuda-nbody) — flagship CUDA project, profiled variant by variant with Nsight Compute · [parallel-matrix-engine](https://github.com/nkaushal99/parallel-matrix-engine) — CPU cache/OpenMP/MPI · [Portfolio](https://nkaushal99.github.io/)

*Timings are LeetGPU best accepted submissions on Tesla T4.*
