#include <cstdio>
#include <cstring>

extern "C" __declspec(dllexport) __declspec(noinline)
bool conferir(const unsigned char* s) {
#ifdef QUARTO
    const unsigned alvo[] = { 66, 155, 239, 308 };
    unsigned soma = 0;
    for (int i = 0; i < 4; ++i) {
        soma += s[i];
        if (soma != alvo[i]) return false;
    }
#else
    const unsigned char alvo[] = { 'A', 'T', 'I', 'F' };
    for (int i = 0; i < 4; ++i)
        if (s[3 - i] != alvo[i]) return false;
#endif
    return true;
}

int main(int argc, char** argv) {
    if (argc != 2 || std::strlen(argv[1]) != 4) return 2;
    const bool ok = conferir(reinterpret_cast<const unsigned char*>(argv[1]));
    std::puts(ok ? "acertou" : "tenta de novo");
    return ok ? 0 : 1;
}

