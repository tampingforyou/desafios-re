
  0000000140001000: 48 89 4C 24 08     mov         qword ptr [rsp+8],rcx
  0000000140001005: 48 83 EC 28        sub         rsp,28h
  0000000140001009: 48 8B 05 F0 8F 01  mov         rax,qword ptr [000000014001A000h]
                    00
  0000000140001010: 48 33 C4           xor         rax,rsp
  0000000140001013: 48 89 44 24 18     mov         qword ptr [rsp+18h],rax
  0000000140001018: C7 44 24 08 42 00  mov         dword ptr [rsp+8],42h
                    00 00
  0000000140001020: C7 44 24 0C 9B 00  mov         dword ptr [rsp+0Ch],9Bh
                    00 00
  0000000140001028: C7 44 24 10 EF 00  mov         dword ptr [rsp+10h],0EFh
                    00 00
  0000000140001030: C7 44 24 14 34 01  mov         dword ptr [rsp+14h],134h
                    00 00
  0000000140001038: C7 44 24 04 00 00  mov         dword ptr [rsp+4],0
                    00 00
  0000000140001040: C7 04 24 00 00 00  mov         dword ptr [rsp],0
                    00
  0000000140001047: EB 08              jmp         0000000140001051
  0000000140001049: 8B 04 24           mov         eax,dword ptr [rsp]
  000000014000104C: FF C0              inc         eax
  000000014000104E: 89 04 24           mov         dword ptr [rsp],eax
  0000000140001051: 83 3C 24 04        cmp         dword ptr [rsp],4
  0000000140001055: 7D 2D              jge         0000000140001084
  0000000140001057: 48 63 04 24        movsxd      rax,dword ptr [rsp]
  000000014000105B: 48 8B 4C 24 30     mov         rcx,qword ptr [rsp+30h]
  0000000140001060: 0F B6 04 01        movzx       eax,byte ptr [rcx+rax]
  0000000140001064: 8B 4C 24 04        mov         ecx,dword ptr [rsp+4]
  0000000140001068: 03 C8              add         ecx,eax
  000000014000106A: 8B C1              mov         eax,ecx
  000000014000106C: 89 44 24 04        mov         dword ptr [rsp+4],eax
  0000000140001070: 48 63 04 24        movsxd      rax,dword ptr [rsp]
  0000000140001074: 8B 44 84 08        mov         eax,dword ptr [rsp+rax*4+8]
  0000000140001078: 39 44 24 04        cmp         dword ptr [rsp+4],eax
  000000014000107C: 74 04              je          0000000140001082
  000000014000107E: 32 C0              xor         al,al
  0000000140001080: EB 04              jmp         0000000140001086
  0000000140001082: EB C5              jmp         0000000140001049
  0000000140001084: B0 01              mov         al,1
  0000000140001086: 48 8B 4C 24 18     mov         rcx,qword ptr [rsp+18h]
  000000014000108B: 48 33 CC           xor         rcx,rsp
  000000014000108E: E8 4D 01 00 00     call        00000001400011E0
  0000000140001093: 48 83 C4 28        add         rsp,28h
  0000000140001097: C3                 ret
