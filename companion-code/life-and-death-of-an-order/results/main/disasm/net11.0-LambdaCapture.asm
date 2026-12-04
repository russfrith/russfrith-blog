; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 256
       lea      rbp, [rsp+0x100]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x100], xmm8
       mov      rax, -192
 
G_M000_IG16:                ;; offset=0x0027
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT G_M000_IG16
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0043
       mov      dword ptr [rbp-0xE4], 0x3E8
       mov      rdi, 0x76EEE9FC4258
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       call     [OrderLife.Variants+<>c__DisplayClass10_0:.ctor():this]
       mov      rax, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x78], rax
       mov      rax, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Region():System.String:this]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      rsi, 0x76EF642AC048
       call     [System.String:op_Equality(System.String,System.String):bool]
       test     eax, eax
       jne      SHORT G_M000_IG03
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, 0x76EEE9C270E8
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x76ef642ac530)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x00E0
       mov      rdi, 0x76EEE9FC4DB8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, 0x76EEE9C270E8
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x76ef642ac530)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
 
G_M000_IG04:                ;; offset=0x0125
       mov      rax, gword ptr [rbp-0x90]
       vmovdqu  xmm0, xmmword ptr [rbp-0xA0]
       vmovdqu  xmmword ptr [rax+0x08], xmm0
       mov      rdi, 0x76EEE9FC3CC0
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, gword ptr [rbp-0x88]
       mov      rdx, 0x76EEE9B2BFD8
       call     [System.Delegate:CtorClosed(System.Object,nint):this]
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0x38], rax
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x48], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0xF8], rax
       mov      rdi, gword ptr [rbp-0xF8]
       lea      rsi, [rbp-0x60]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       nop      
 
G_M000_IG05:                ;; offset=0x01A8
       jmp      G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01AD
       mov      rdi, 0x76EEE9FC4DBC
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x76EEE9FC40A0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x68], rax
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      rsi, 0x76EEE9FC4DC0
       call     CORINFO_HELP_DELEGATEPROFILE32
       mov      rax, gword ptr [rbp-0xE0]
       mov      gword ptr [rbp-0x100], rax
       mov      rax, gword ptr [rbp-0x100]
       mov      rsi, gword ptr [rbp-0x68]
       mov      rdi, gword ptr [rax+0x10]
       mov      rax, gword ptr [rbp-0x100]
       call     [rax+0x18]System.Func`2[System.__Canon,System.Decimal]:Invoke(System.__Canon):System.Decimal:this
       mov      qword ptr [rbp-0xB8], rax
       mov      qword ptr [rbp-0xB0], rdx
       mov      rdx, qword ptr [rbp-0xB8]
       mov      rcx, qword ptr [rbp-0xB0]
       mov      rdi, qword ptr [rbp-0xC8]
       mov      rsi, qword ptr [rbp-0xC0]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD8], rax
       mov      qword ptr [rbp-0xD0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD8]
       vmovups  xmmword ptr [rbp-0x48], xmm0
 
G_M000_IG07:                ;; offset=0x0274
       mov      eax, dword ptr [rbp-0xE4]
       dec      eax
       mov      dword ptr [rbp-0xE4], eax
       cmp      dword ptr [rbp-0xE4], 0
       jg       SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x028B
       lea      rdi, [rbp-0xE4]
       mov      esi, 97
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG09:                ;; offset=0x029E
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x76EEE9FC40A0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG06
 
G_M000_IG10:                ;; offset=0x02BA
       call     G_M000_IG13
       nop      
 
G_M000_IG11:                ;; offset=0x02C0
       mov      rdi, 0x76EEE9FC4ECC
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x48]
       mov      rdx, qword ptr [rbp-0x40]
 
G_M000_IG12:                ;; offset=0x02D7
       add      rsp, 256
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x02E0
       push     rax
 
G_M000_IG14:                ;; offset=0x02E1
       mov      rdi, 0x76EEE9FC4EC8
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x76EEE9FC40A0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x0305
       add      rsp, 8
       ret      
 
; Total bytes of code 778

; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 256
       lea      rbp, [rsp+0x100]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x100], xmm8
       mov      rax, -192
 
G_M000_IG16:                ;; offset=0x0027
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT G_M000_IG16
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0043
       mov      dword ptr [rbp-0xE4], 0x3E8
       mov      rdi, 0x76EEE9FC4258
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       call     [OrderLife.Variants+<>c__DisplayClass10_0:.ctor():this]
       mov      rax, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x78], rax
       mov      rax, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Region():System.String:this]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      rsi, 0x76EF642AC048
       call     [System.String:op_Equality(System.String,System.String):bool]
       test     eax, eax
       jne      SHORT G_M000_IG03
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       vmovups  xmm0, xmmword ptr [(reloc 0x76ef642ac530)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x00D0
       mov      rdi, 0x76EEE9FC4DB8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       vmovups  xmm0, xmmword ptr [(reloc 0x76ef642ac530)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
 
G_M000_IG04:                ;; offset=0x0105
       mov      rax, gword ptr [rbp-0x90]
       vmovdqu  xmm0, xmmword ptr [rbp-0xA0]
       vmovdqu  xmmword ptr [rax+0x08], xmm0
       mov      rdi, 0x76EEE9FC3CC0
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, gword ptr [rbp-0x88]
       mov      rdx, 0x76EEE9B2BFD8
       call     [System.Delegate:CtorClosed(System.Object,nint):this]
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0x38], rax
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x48], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0xF8], rax
       mov      rdi, gword ptr [rbp-0xF8]
       lea      rsi, [rbp-0x60]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       nop      
 
G_M000_IG05:                ;; offset=0x0188
       jmp      G_M000_IG07
 
G_M000_IG06:                ;; offset=0x018D
       mov      rdi, 0x76EEE9FC4DBC
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x76EEE9FC40A0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x68], rax
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      rsi, 0x76EEE9FC4DC0
       call     CORINFO_HELP_DELEGATEPROFILE32
       mov      rax, gword ptr [rbp-0xE0]
       mov      gword ptr [rbp-0x100], rax
       mov      rax, gword ptr [rbp-0x100]
       mov      rsi, gword ptr [rbp-0x68]
       mov      rdi, gword ptr [rax+0x10]
       mov      rax, gword ptr [rbp-0x100]
       call     [rax+0x18]System.Func`2[System.__Canon,System.Decimal]:Invoke(System.__Canon):System.Decimal:this
       mov      qword ptr [rbp-0xB8], rax
       mov      qword ptr [rbp-0xB0], rdx
       mov      rdx, qword ptr [rbp-0xB8]
       mov      rcx, qword ptr [rbp-0xB0]
       mov      rdi, qword ptr [rbp-0xC8]
       mov      rsi, qword ptr [rbp-0xC0]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD8], rax
       mov      qword ptr [rbp-0xD0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD8]
       vmovups  xmmword ptr [rbp-0x48], xmm0
 
G_M000_IG07:                ;; offset=0x0254
       mov      eax, dword ptr [rbp-0xE4]
       dec      eax
       mov      dword ptr [rbp-0xE4], eax
       cmp      dword ptr [rbp-0xE4], 0
       jg       SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x026B
       lea      rdi, [rbp-0xE4]
       mov      esi, 97
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG09:                ;; offset=0x027E
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x76EEE9FC40A0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG06
 
G_M000_IG10:                ;; offset=0x029A
       call     G_M000_IG13
       nop      
 
G_M000_IG11:                ;; offset=0x02A0
       mov      rdi, 0x76EEE9FC4ECC
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x48]
       mov      rdx, qword ptr [rbp-0x40]
 
G_M000_IG12:                ;; offset=0x02B7
       add      rsp, 256
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x02C0
       push     rax
 
G_M000_IG14:                ;; offset=0x02C1
       mov      rdi, 0x76EEE9FC4EC8
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x76EEE9FC40A0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x02E5
       add      rsp, 8
       ret      
 
; Total bytes of code 746

; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 65248
; 4 inlinees with PGO data; 69 single block inlinees; 5 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 152
       lea      rbp, [rsp+0xC0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  xmmword ptr [rbp-0x68], xmm8
       xor      eax, eax
       mov      qword ptr [rbp-0x58], rax
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x002C
       mov      rdi, 0x76EEE9FC4258
       call     CORINFO_HELP_NEWSFAST
       mov      edx, dword ptr [rbx+0x08]
       vmovups  xmm0, xmmword ptr [(reloc 0x76ef642ac530)]
       lea      r15, bword ptr [rax+0x08]
       vmovups  xmmword ptr [r15], xmm0
       xor      r14d, r14d
       xor      r13d, r13d
       xor      edx, edx
       xor      r12d, r12d
       mov      rbx, gword ptr [rbx+0x10]
       mov      ecx, dword ptr [rbx+0x14]
       mov      dword ptr [rbp-0xAC], ecx
 
G_M000_IG03:                ;; offset=0x0067
       xor      eax, eax
 
G_M000_IG04:                ;; offset=0x0069
       cmp      eax, dword ptr [rbx+0x10]
       jae      G_M000_IG10
 
G_M000_IG05:                ;; offset=0x0072
       mov      rdx, gword ptr [rbx+0x08]
       cmp      eax, dword ptr [rdx+0x08]
       jae      G_M000_IG33
       mov      rdx, gword ptr [rdx+8*rax+0x10]
       inc      eax
       mov      qword ptr [rbp-0xC0], rax
       mov      eax, dword ptr [rdx+0x18]
       mov      edi, dword ptr [rdx+0x1C]
       mov      rsi, qword ptr [rdx+0x20]
       mov      edx, dword ptr [rdx+0x10]
       test     edx, edx
       jl       G_M000_IG12
       xor      r9d, r9d
 
G_M000_IG06:                ;; offset=0x00A5
       mov      r10d, edx
       mov      dword ptr [rbp-0x38], eax
       mov      dword ptr [rbp-0x34], edi
       mov      qword ptr [rbp-0x30], rsi
       mov      dword ptr [rbp-0x48], r9d
       xor      edx, edx
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], r10
       add      eax, r9d
       shr      eax, 16
       movzx    rdx, al
       mov      eax, edi
       or       eax, dword ptr [rbp-0x2C]
       jne      G_M000_IG18
       cmp      dword ptr [rbp-0x3C], 0
       jne      G_M000_IG16
       mov      esi, dword ptr [rbp-0x30]
       imul     rsi, r10
       cmp      edx, 28
       jg       G_M000_IG13
 
G_M000_IG07:                ;; offset=0x00ED
       mov      qword ptr [rbp-0x30], rsi
 
G_M000_IG08:                ;; offset=0x00F1
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG09:                ;; offset=0x0107
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0x78], xmm0
       vmovups  xmm0, xmmword ptr [r15]
       vmovups  xmmword ptr [rbp-0x88], xmm0
       lea      rdi, [rbp-0x78]
       lea      rsi, [rbp-0x88]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x78]
       mov      esi, dword ptr [rbp-0x74]
       mov      rdx, qword ptr [rbp-0x70]
       mov      dword ptr [rbp-0x98], r14d
       mov      dword ptr [rbp-0x94], r13d
       mov      qword ptr [rbp-0x90], r12
       mov      dword ptr [rbp-0xA8], edi
       mov      dword ptr [rbp-0xA4], esi
       mov      qword ptr [rbp-0xA0], rdx
       lea      rdi, [rbp-0x98]
       lea      rsi, [rbp-0xA8]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r14d, dword ptr [rbp-0x98]
       mov      r13d, dword ptr [rbp-0x94]
       mov      r12, qword ptr [rbp-0x90]
       mov      ecx, dword ptr [rbp-0xAC]
       cmp      ecx, dword ptr [rbx+0x14]
       mov      rax, qword ptr [rbp-0xC0]
       je       G_M000_IG04
       jmp      G_M000_IG32
 
G_M000_IG10:                ;; offset=0x01A7
       mov      eax, r13d
       shl      rax, 32
       mov      ecx, r14d
       or       rax, rcx
       mov      rdx, r12
 
G_M000_IG11:                ;; offset=0x01B7
       add      rsp, 152
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x01C9
       mov      r9d, 0xFFFFFFFF80000000
       neg      edx
       jmp      G_M000_IG06
 
G_M000_IG13:                ;; offset=0x01D6
       cmp      edx, 47
       jg       G_M000_IG31
       add      edx, -29
       mov      eax, edx
       mov      rdx, 0x76EEE8AC5AF8
       mov      rdi, qword ptr [rdx+8*rax]
       mov      rax, rsi
       xor      edx, edx
       div      rdx:rax, rdi
       mov      rdx, rax
       imul     rdx, rdi
       sub      rsi, rdx
       mov      rdx, rax
       shr      rdi, 1
       cmp      rsi, rdi
       jb       SHORT G_M000_IG15
       ja       SHORT G_M000_IG14
       test     al, 1
       je       SHORT G_M000_IG15
 
G_M000_IG14:                ;; offset=0x0215
       lea      rdx, [rax+0x01]
 
G_M000_IG15:                ;; offset=0x0219
       mov      dword ptr [rbp-0x4C], 28
       mov      rsi, rdx
       mov      edx, dword ptr [rbp-0x4C]
       jmp      G_M000_IG07
 
G_M000_IG16:                ;; offset=0x022B
       mov      dword ptr [rbp-0x4C], edx
       mov      eax, dword ptr [rbp-0x30]
       mul      rdx:rax, r10
       mov      qword ptr [rbp-0x68], rax
 
G_M000_IG17:                ;; offset=0x0238
       mov      dword ptr [rbp-0x60], edx
       mov      esi, 2
       jmp      G_M000_IG26
 
G_M000_IG18:                ;; offset=0x0245
       cmp      dword ptr [rbp-0x3C], 0
       jne      SHORT G_M000_IG21
       mov      dword ptr [rbp-0x4C], edx
       mov      eax, r10d
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      qword ptr [rbp-0x68], rax
       test     edi, edi
       je       SHORT G_M000_IG20
       mov      esi, r10d
       mov      r10d, edi
       imul     rsi, r10
       add      rsi, rdx
       mov      rax, rsi
       shr      rax, 32
       je       SHORT G_M000_IG19
       mov      qword ptr [rbp-0x60], rsi
       mov      esi, 3
       jmp      G_M000_IG27
 
G_M000_IG19:                ;; offset=0x0283
       mov      rdx, rsi
       jmp      SHORT G_M000_IG17
 
G_M000_IG20:                ;; offset=0x0288
       mov      rdx, rsi
       jmp      SHORT G_M000_IG17
 
G_M000_IG21:                ;; offset=0x028D
       mov      dword ptr [rbp-0x4C], edx
       mov      rax, r10
       mul      rdx:rax, rsi
       mov      qword ptr [rbp-0xB8], rdx
       mov      qword ptr [rbp-0x68], rax
       test     edi, edi
       je       SHORT G_M000_IG24
       xor      eax, eax
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      r9, qword ptr [rbp-0xB8]
       add      r9, rax
       cmp      r9, rax
       jae      SHORT G_M000_IG22
       lea      rsi, [rdx+0x01]
 
G_M000_IG22:                ;; offset=0x02C0
       mov      eax, edi
       mul      rdx:rax, r10
       add      rsi, rdx
       add      r9, rax
       cmp      r9, rax
       jae      SHORT G_M000_IG23
       inc      rsi
 
G_M000_IG23:                ;; offset=0x02D3
       mov      qword ptr [rbp-0x60], r9
       mov      qword ptr [rbp-0x58], rsi
       mov      esi, 5
       jmp      SHORT G_M000_IG26
 
G_M000_IG24:                ;; offset=0x02E2
       mov      rdx, qword ptr [rbp-0xB8]
       mov      qword ptr [rbp-0x60], rdx
       mov      esi, 3
       jmp      SHORT G_M000_IG26
 
G_M000_IG25:                ;; offset=0x02F4
       test     esi, esi
       je       SHORT G_M000_IG31
       dec      esi
 
G_M000_IG26:                ;; offset=0x02FA
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG25
 
G_M000_IG27:                ;; offset=0x0306
       cmp      esi, 2
       ja       SHORT G_M000_IG30
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG29
 
G_M000_IG28:                ;; offset=0x0313
       lea      rdi, [rbp-0x68]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG29:                ;; offset=0x031F
       mov      rdi, qword ptr [rbp-0x68]
       mov      qword ptr [rbp-0x30], rdi
       mov      edi, dword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x34], edi
       jmp      G_M000_IG08
 
G_M000_IG30:                ;; offset=0x0332
       mov      edx, dword ptr [rbp-0x4C]
       jmp      SHORT G_M000_IG28
 
G_M000_IG31:                ;; offset=0x0337
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      G_M000_IG09
 
G_M000_IG32:                ;; offset=0x0345
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG33:                ;; offset=0x034C
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 850

