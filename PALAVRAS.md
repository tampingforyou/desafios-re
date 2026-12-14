# desafios 03 e 04

os dois programas recebem quatro letras. pra compilar, abre o x64 Native Tools Command Prompt do Visual Studio 2022 na pasta do projeto e roda `palavras.cmd`. os arquivos .asm aqui são recortes da função conferir. os endereços são VAs preferenciais destes builds x64 com /Od.

<details>
<summary>03 · de trás pra frente</summary>

no [terceiro.asm](terceiro.asm) aparecem os bytes 41 54 49 46 em hexadecimal. lendo em ASCII dá ATIF, mas essa entrada falhou. em 0x140001039 o índice é subtraído de 3 antes da leitura. isso faz o programa comparar a última letra primeiro.

`terceiro.exe FITA` retornou acertou. `terceiro.exe ATIF` retornou tenta de novo.

SHA-256 do build local A64F37AB07D5A3208138BAD8C1BDF350C7F2DED93D05EF0B96C1C4F6C339E977
</details>

<details>
<summary>04 · somas acumuladas</summary>

no [quarto.asm](quarto.asm), os valores 42h, 9Bh, EFh e 134h equivalem a 66, 155, 239 e 308. em 0x140001068 o próximo byte entra na soma. em 0x140001078 o programa compara o total com o valor da rodada.

| posição | conta | ASCII |
|---|---|---|
| 1 | 66 − 0 | B |
| 2 | 155 − 66 | Y |
| 3 | 239 − 155 | T |
| 4 | 308 − 239 | E |

`quarto.exe BYTE` retornou acertou. `quarto.exe BYTX` retornou tenta de novo.

SHA-256 do build local 3DAE8715E30C54699B51ABA9B85D9AA3B09F381BFF6A235654ADF6F6E7102790
</details>
