#include <cuda_runtime.h>
#include <cmath>

__global__ void gelu_kernel(const float* X, float* Y, int N) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    if (tid >= N)
        return;

    float x = X[tid];
    Y[tid] = 0.5f * x * (1.0f + erff(x * 0.7071067811865475f));
}

// X, Y are device pointers
extern "C" void solve(const float* X, float* Y, int N) {
    int threadsPerBlock = 256;
    int blocksPerGrid = (N + threadsPerBlock - 1) / threadsPerBlock;

    gelu_kernel<<<blocksPerGrid, threadsPerBlock>>>(X, Y, N);
    cudaDeviceSynchronize();
}
