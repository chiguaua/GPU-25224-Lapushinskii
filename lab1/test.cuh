#include <chrono>
#include <cstdlib>

void check(cudaError_t status) {
    if (status != cudaSuccess) {
        fprintf(stderr, "%s\n", cudaGetErrorString(status));
        exit(1);
    }
}

using Clock = std::chrono::steady_clock;
double elapsed(Clock::time_point start) {
    return std::chrono::duration<double, std::milli>(Clock::now() - start).count();
}

template<class T>
void test(const char* type) {
    const char* names[] = {"sin", "sinf", "__sinf"};
    size_t bytes = N * sizeof(T);
    T* gpu;
    check(cudaMalloc(&gpu, bytes));
    T* cpu = new T[N]();
    int blocks = (N + 255) / 256;

    for (int f = 0; f < 3; f++) {
        fillArray<<<blocks, 256>>>(gpu, f);
        check(cudaDeviceSynchronize());

        auto start = Clock::now();
        for (int r = 0; r < 5; r++)
            fillArray<<<blocks, 256>>>(gpu, f);
        check(cudaDeviceSynchronize());
        double kernel = elapsed(start) / 5;

        start = Clock::now();
        check(cudaMemcpy(cpu, gpu, bytes, cudaMemcpyDeviceToHost));
        double copy = elapsed(start);
        printf("%s,%s,%.8e,%.4f,%.4f\n", type, names[f], error(cpu), kernel, copy);
    }
    cudaFree(gpu);
    delete[] cpu;
}
