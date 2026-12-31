#include <cuda_runtime.h>

__global__ void leaky_relu_kernel(const float* input, float* output, int N, float alpha) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx < N) {
        if (input[idx] > 0.0f)
            output[idx] = input[idx];
        else
            output[idx] = alpha * input[idx];
    }
}

// input, output are device pointers
extern "C" void solve(const float* input, float* output, int N, float alpha) {
    int threadsPerBlock = 256;
    int blocksPerGrid = (N + threadsPerBlock - 1) / threadsPerBlock;
    leaky_relu_kernel<<<blocksPerGrid, threadsPerBlock>>>(input, output, N, alpha);
    cudaDeviceSynchronize();
}
