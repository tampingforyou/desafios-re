#include <cstdio>
#include <cstdlib>
extern "C" __declspec(dllexport) __declspec(noinline) bool conferir(unsigned x) {
#ifdef SEGUNDO
    return (x ^ 0x56u) == 0x71u;
#else
    return x * 7u + 3u == 206u;
#endif
}
int main(int argc, char** argv) {
    if (argc != 2) return 2;
    char* fim{};
    unsigned long n = std::strtoul(argv[1], &fim, 10);
    bool ok = fim != argv[1] && !*fim && n < 100 && conferir(n);
    std::puts(ok ? "acertou" : "tenta de novo");
    return ok ? 0 : 1;
}
