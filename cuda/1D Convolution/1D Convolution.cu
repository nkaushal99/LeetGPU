#include <cuda_runtime.h>

__global__ void convolution_1d_kernel(const float* input, int input_size,
                                      const float* kernel, int kernel_size,
                                      float* output) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    if (idx >= input_size)
        return;

    float sum = 0.0f;
    for (int k = 0; k < kernel_size; ++k) {
        int input_idx = idx - k;
        if (input_idx >= 0 && input_idx < input_size) {
            sum += input[input_idx] * kernel[k];
        }
    }
    output[idx] = sum;
}

// input, input_size, kernel, kernel_size, output are device pointers
extern "C" void solve(const float* input, int input_size, const float* kernel,
                      int kernel_size, float* output) {
    int threadsPerBlock = 256;
    int blocksPerGrid = (input_size + threadsPerBlock - 1) / threadsPerBlock;
    convolution_1d_kernel<<<blocksPerGrid, threadsPerBlock>>>(
        input, input_size, kernel, kernel_size, output);
    cudaDeviceSynchronize();
}
