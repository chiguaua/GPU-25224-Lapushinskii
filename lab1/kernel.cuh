#include <cuda_runtime.h>
#include <cmath>
#include <cstdio>

#ifndef LAB_SIZE
#define LAB_SIZE 1000000000
#endif
constexpr int N = LAB_SIZE;
constexpr double PI = 3.141592653589793;

template<class T>
__global__ void fillArray(T* a, int f) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i >= N) return;
    double x = (i % 360) * PI / 180.0;
    if (f == 0) a[i] = sin(x);
    if (f == 1) a[i] = sinf(float(x));
    if (f == 2) a[i] = __sinf(float(x));
}
