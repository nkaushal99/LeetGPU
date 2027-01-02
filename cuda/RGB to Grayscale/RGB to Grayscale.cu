#include <cuda_runtime.h>

__global__ void rgb_to_grayscale_kernel(const unsigned char* input, unsigned char* output, int width, int height) {
    int tid = blockIdx.x * blockDim.x + threadIdx.x;
    if (tid >= width * height)
        return;

    output[tid] = (unsigned char)(0.299f * input[tid * 3] + 0.587f * input[tid * 3 + 1] + 0.114f * input[tid * 3 + 2]);
}

// input, output are device pointers
extern "C" void solve(const unsigned char* input, unsigned char* output, int width, int height) {
    int threadsPerBlock = 256;
    int blocksPerGrid = (width * height + threadsPerBlock - 1) / threadsPerBlock;

    rgb_to_grayscale_kernel<<<blocksPerGrid, threadsPerBlock>>>(input, output, width, height);
    cudaDeviceSynchronize();
}
