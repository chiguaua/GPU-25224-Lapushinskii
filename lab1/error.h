template<class T>
double error(T* a) {
    double ref[360], sum = 0;
    for (int k = 0; k < 360; k++)
        ref[k] = std::sin(k * PI / 180.0);
    for (int i = 0; i < N; i++)
        sum += std::abs(ref[i % 360] - a[i]);
    return sum / N;
}
