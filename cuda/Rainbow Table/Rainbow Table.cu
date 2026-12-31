#include <cuda_runtime.h>
#include <cstdint>

__device__ __forceinline__ uint32_t hash_function(uint32_t x, uint32_t R) {
    uint32_t y = x + R;
    y ^= y << 13;
    y ^= y >> 17;
    y ^= y << 5;
    return y;
}

__global__ void rainbow_table_kernel(const uint32_t* input, uint32_t* output,
                                     int N, int chain_length, uint32_t R) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= N)
        return;

    uint32_t x = input[idx];
    for (int i = 0; i < chain_length; ++i) {
        x = hash_function(x, R);
    }
    output[idx] = x;
}

// input, output are device pointers
extern "C" void solve(const uint32_t* input, uint32_t* output, int N,
                      int chain_length, uint32_t R) {
    if (N <= 0)
        return;

    int threadsPerBlock = 256;
    int blocksPerGrid = (N + threadsPerBlock - 1) / threadsPerBlock;

    rainbow_table_kernel<<<blocksPerGrid, threadsPerBlock>>>(
        input, output, N, chain_length, R);
    cudaDeviceSynchronize();
}
