![etapa 7 de 7](https://img.shields.io/badge/etapa-07%20%2F%2007-FF405B?style=flat-square)

# engenharia reversa · quatro crackmes em C++

| desafio | tema | material |
|---|---|---|
| 01 | multiplicação e soma | [assembly](primeiro.asm) |
| 02 | xor | [assembly](segundo.asm) |
| 03 | ordem dos caracteres | [assembly](terceiro.asm) |
| 04 | soma acumulada | [assembly](quarto.asm) |

[compilar e resolver os desafios 03 e 04](PALAVRAS.md) · [comparar os executáveis com pefile](https://github.com/tampingforyou/pefile/blob/master/COMPARAR.md)

## desafios 01 e 02

montei dois desafios pequenos pra comparar o código com o assembly que o compilador gera. cada programa recebe um número de 0 a 99. dá pra tentar resolver só pelos arquivos .asm antes de abrir o fonte.

no x64 Native Tools Command Prompt do VS 2022, roda:

```cmd
compilar.cmd
dumpbin /exports primeiro.exe
dumpbin /disasm primeiro.exe
dumpbin /exports segundo.exe
dumpbin /disasm segundo.exe
```

nos dois builds locais (MSVC x64, /Od, dumpbin 14.44.35230.0), a função exportada conferir ficou no RVA 0x1000. os endereços nos trechos são VAs da imagem no arquivo. o primeiro argumento inteiro chega em ECX. recompilar pode mudar os endereços e hashes.

<details>
<summary>01 · multiplicação e soma</summary>

em 0x140001008 aparece imul por 7. logo depois vem add de 3 e uma comparação com 0xCE, ou 206. se os valores diferem, o salto leva ao retorno falso.

(206 − 3) / 7 = 29

testei primeiro.exe 29 e apareceu “acertou”. com 28 apareceu “tenta de novo”.

SHA-256 do executável analisado: 4C32ECAFC19AF652701E8AF64F23EC4A789BA4449BA8CB0DDE0AC13C9EB0348E
</details>

<details>
<summary>02 · xor</summary>

em 0x14000100C o programa aplica xor com 0x56 e compara o resultado com 0x71. aplicar o mesmo xor duas vezes devolve o valor original.

0x71 xor 0x56 = 0x27 = 39

testei segundo.exe 39 e apareceu “acertou”. com 38 apareceu “tenta de novo”.

SHA-256 do executável analisado: 446FF4717110561ACF65AF491C98A623F39FEB765AFAF7A1CBE95DADC0663A78
</details>

