#include <cuda_runtime.h>

__global__ void swiglu_kernel(const float* input, float* output, int halfN) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    if (tid >= halfN)
        return;

    // calculate silu
    float x = input[tid];
    float silu = x / (1.0f + __expf(-x));

    // calculate swiglu
    output[tid] = silu * input[tid + halfN];
}

// input, output are device pointers
extern "C" void solve(const float* input, float* output, int N) {
    int halfN = N / 2;
    int threadsPerBlock = 256;
    int blocksPerGrid = (halfN + threadsPerBlock - 1) / threadsPerBlock;

    swiglu_kernel<<<blocksPerGrid, threadsPerBlock>>>(input, output, halfN);
    cudaDeviceSynchronize();
}
