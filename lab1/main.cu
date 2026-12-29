#include "kernel.cuh"
#include "error.h"
#include "test.cuh"

int main() {
    puts("type,function,err,kernel_ms,copy_ms");
    test<float>("float");
    test<double>("double");
}
