@echo off
cl /nologo /Od /EHsc palavras.cpp /Fe:terceiro.exe
if errorlevel 1 exit /b 1
cl /nologo /Od /EHsc /DQUARTO palavras.cpp /Fe:quarto.exe
if errorlevel 1 exit /b 1
for %%i in (terceiro quarto) do dumpbin /disasm %%i.exe > %%i.txt
