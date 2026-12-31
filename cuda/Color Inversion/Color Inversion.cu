#include <cuda_runtime.h>

__global__ void invert_kernel(const unsigned char* image, int width, int height) {
    int idx = blockIdx.x * blockDim.x + threadIdx.x;
    int total = width * height;
    if (idx < total) {
        // Each pixel has 4 channels (RGBA)
        // Note: image is not const in actual memory, we cast away const
        unsigned char* img = const_cast<unsigned char*>(image);

        img[idx * 4 + 0] = 255 - img[idx * 4 + 0];  // R
        img[idx * 4 + 1] = 255 - img[idx * 4 + 1];  // G
        img[idx * 4 + 2] = 255 - img[idx * 4 + 2];  // B
        // Alpha channel (idx * 4 + 3) remains unchanged
    }
}

// image is a device pointer
extern "C" void solve(const unsigned char* image, int width, int height) {
    int total = width * height;
    int threadsPerBlock = 256;
    int blocksPerGrid = (total + threadsPerBlock - 1) / threadsPerBlock;
    invert_kernel<<<blocksPerGrid, threadsPerBlock>>>(image, width, height);
    cudaDeviceSynchronize();
}
