@echo off
cl /nologo /Od /EHsc desafio.cpp /Fe:primeiro.exe
if errorlevel 1 exit /b 1
cl /nologo /Od /EHsc /DSEGUNDO desafio.cpp /Fe:segundo.exe
