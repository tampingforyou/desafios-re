
  0000000140001000: 48 89 4C 24 08     mov         qword ptr [rsp+8],rcx
  0000000140001005: 48 83 EC 18        sub         rsp,18h
  0000000140001009: C6 44 24 04 41     mov         byte ptr [rsp+4],41h
  000000014000100E: C6 44 24 05 54     mov         byte ptr [rsp+5],54h
  0000000140001013: C6 44 24 06 49     mov         byte ptr [rsp+6],49h
  0000000140001018: C6 44 24 07 46     mov         byte ptr [rsp+7],46h
  000000014000101D: C7 04 24 00 00 00  mov         dword ptr [rsp],0
                    00
  0000000140001024: EB 08              jmp         000000014000102E
  0000000140001026: 8B 04 24           mov         eax,dword ptr [rsp]
  0000000140001029: FF C0              inc         eax
  000000014000102B: 89 04 24           mov         dword ptr [rsp],eax
  000000014000102E: 83 3C 24 04        cmp         dword ptr [rsp],4
  0000000140001032: 7D 26              jge         000000014000105A
  0000000140001034: B8 03 00 00 00     mov         eax,3
  0000000140001039: 2B 04 24           sub         eax,dword ptr [rsp]
  000000014000103C: 48 98              cdqe
  000000014000103E: 48 8B 4C 24 20     mov         rcx,qword ptr [rsp+20h]
  0000000140001043: 0F B6 04 01        movzx       eax,byte ptr [rcx+rax]
  0000000140001047: 48 63 0C 24        movsxd      rcx,dword ptr [rsp]
  000000014000104B: 0F B6 4C 0C 04     movzx       ecx,byte ptr [rsp+rcx+4]
  0000000140001050: 3B C1              cmp         eax,ecx
  0000000140001052: 74 04              je          0000000140001058
  0000000140001054: 32 C0              xor         al,al
  0000000140001056: EB 04              jmp         000000014000105C
  0000000140001058: EB CC              jmp         0000000140001026
  000000014000105A: B0 01              mov         al,1
  000000014000105C: 48 83 C4 18        add         rsp,18h
  0000000140001060: C3                 ret
