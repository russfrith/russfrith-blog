; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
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
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0043
       mov      dword ptr [rbp-0xE8], 0x3E8
       mov      rdi, 0x723068B29B38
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
       mov      rsi, 0x7230E2A83A60
       call     [System.String:op_Equality(System.String,System.String):bool]
       test     eax, eax
       jne      SHORT G_M000_IG03
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, 0x7230687B4F68
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x7230e2a840a0)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x00E0
       mov      rdi, 0x723068B2A588
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, 0x7230687B4F68
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x7230e2a840a0)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
 
G_M000_IG04:                ;; offset=0x0125
       mov      rax, gword ptr [rbp-0x90]
       vmovdqu  xmm0, xmmword ptr [rbp-0xA0]
       vmovdqu  xmmword ptr [rax+0x08], xmm0
       mov      rdi, 0x723068B291F8
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, gword ptr [rbp-0x88]
       mov      rdx, 0x723068B30990
       call     [System.MulticastDelegate:CtorClosed(System.Object,nint):this]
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
       mov      rdi, 0x723068B2A58C
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x723068B29980
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x68], rax
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      rsi, 0x723068B2A590
       call     CORINFO_HELP_DELEGATEPROFILE32
       mov      rax, gword ptr [rbp-0xE0]
       mov      gword ptr [rbp-0x100], rax
       mov      rax, gword ptr [rbp-0x100]
       mov      rsi, gword ptr [rbp-0x68]
       mov      rdi, gword ptr [rax+0x08]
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
       mov      eax, dword ptr [rbp-0xE8]
       dec      eax
       mov      dword ptr [rbp-0xE8], eax
       cmp      dword ptr [rbp-0xE8], 0
       jg       SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x028B
       lea      rdi, [rbp-0xE8]
       mov      esi, 97
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG09:                ;; offset=0x029C
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x723068B29980
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG06
 
G_M000_IG10:                ;; offset=0x02B8
       call     G_M000_IG13
       nop      
 
G_M000_IG11:                ;; offset=0x02BE
       mov      rdi, 0x723068B2A69C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x48]
       mov      rdx, qword ptr [rbp-0x40]
 
G_M000_IG12:                ;; offset=0x02D5
       add      rsp, 256
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x02DE
       push     rax
 
G_M000_IG14:                ;; offset=0x02DF
       mov      rdi, 0x723068B2A698
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x723068B29980
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x0303
       add      rsp, 8
       ret      
 
; Total bytes of code 776

; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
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
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0043
       mov      dword ptr [rbp-0xE8], 0x3E8
       mov      rdi, 0x723068B29B38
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
       mov      rsi, 0x7230E2A83A60
       call     [System.String:op_Equality(System.String,System.String):bool]
       test     eax, eax
       jne      SHORT G_M000_IG03
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       vmovups  xmm0, xmmword ptr [(reloc 0x7230e2a840a0)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x00D0
       mov      rdi, 0x723068B2A588
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       vmovups  xmm0, xmmword ptr [(reloc 0x7230e2a840a0)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
 
G_M000_IG04:                ;; offset=0x0105
       mov      rax, gword ptr [rbp-0x90]
       vmovdqu  xmm0, xmmword ptr [rbp-0xA0]
       vmovdqu  xmmword ptr [rax+0x08], xmm0
       mov      rdi, 0x723068B291F8
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, gword ptr [rbp-0x88]
       mov      rdx, 0x723068B30990
       call     [System.MulticastDelegate:CtorClosed(System.Object,nint):this]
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
       mov      rdi, 0x723068B2A58C
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x723068B29980
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x68], rax
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      rsi, 0x723068B2A590
       call     CORINFO_HELP_DELEGATEPROFILE32
       mov      rax, gword ptr [rbp-0xE0]
       mov      gword ptr [rbp-0x100], rax
       mov      rax, gword ptr [rbp-0x100]
       mov      rsi, gword ptr [rbp-0x68]
       mov      rdi, gword ptr [rax+0x08]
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
       mov      eax, dword ptr [rbp-0xE8]
       dec      eax
       mov      dword ptr [rbp-0xE8], eax
       cmp      dword ptr [rbp-0xE8], 0
       jg       SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x026B
       lea      rdi, [rbp-0xE8]
       mov      esi, 97
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG09:                ;; offset=0x027C
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x723068B29980
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG06
 
G_M000_IG10:                ;; offset=0x0298
       call     G_M000_IG13
       nop      
 
G_M000_IG11:                ;; offset=0x029E
       mov      rdi, 0x723068B2A69C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x48]
       mov      rdx, qword ptr [rbp-0x40]
 
G_M000_IG12:                ;; offset=0x02B5
       add      rsp, 256
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x02BE
       push     rax
 
G_M000_IG14:                ;; offset=0x02BF
       mov      rdi, 0x723068B2A698
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x723068B29980
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x02E3
       add      rsp, 8
       ret      
 
; Total bytes of code 744

; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 64504
; 4 inlinees with PGO data; 74 single block inlinees; 5 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 200
       lea      rbp, [rsp+0xF0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0x90], ymm8
       vmovdqu  ymmword ptr [rbp-0x70], ymm8
       xor      eax, eax
       mov      qword ptr [rbp-0x50], rax
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x0034
       mov      rdi, 0x723068B29B38
       call     CORINFO_HELP_NEWSFAST
       mov      rdx, gword ptr [rbx+0x08]
       mov      rdi, 0x7230E2A83A60
       cmp      rdx, rdi
       je       SHORT G_M000_IG05
 
G_M000_IG03:                ;; offset=0x0056
       test     rdx, rdx
       je       SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x005B
       mov      edx, dword ptr [rdx+0x08]
 
G_M000_IG05:                ;; offset=0x005E
       vmovups  xmm0, xmmword ptr [(reloc 0x7230e2a840a0)]
       lea      r15, bword ptr [rax+0x08]
       vmovups  xmmword ptr [r15], xmm0
       xor      r14d, r14d
       xor      r13d, r13d
       xor      edx, edx
       xor      r12d, r12d
       mov      rbx, gword ptr [rbx+0x10]
       mov      ecx, dword ptr [rbx+0x14]
       mov      dword ptr [rbp-0xD4], ecx
 
G_M000_IG06:                ;; offset=0x0087
       xor      eax, eax
       jmp      G_M000_IG13
 
G_M000_IG07:                ;; offset=0x008E
       mov      rdx, gword ptr [rbx+0x08]
       cmp      eax, dword ptr [rdx+0x08]
       jae      G_M000_IG36
       mov      rdx, gword ptr [rdx+8*rax+0x10]
       inc      eax
       mov      qword ptr [rbp-0xE8], rax
       mov      eax, dword ptr [rdx+0x18]
       mov      edi, dword ptr [rdx+0x1C]
       mov      rsi, qword ptr [rdx+0x20]
       mov      edx, dword ptr [rdx+0x10]
       test     edx, edx
       jl       G_M000_IG16
 
G_M000_IG08:                ;; offset=0x00BE
       xor      r9d, r9d
 
G_M000_IG09:                ;; offset=0x00C1
       mov      edx, edx
       mov      qword ptr [rbp-0xE0], rdx
       mov      dword ptr [rbp-0x38], eax
       mov      dword ptr [rbp-0x34], edi
       mov      qword ptr [rbp-0x30], rsi
       mov      dword ptr [rbp-0x48], r9d
       xor      eax, eax
       mov      dword ptr [rbp-0x44], eax
       mov      qword ptr [rbp-0x40], rdx
       add      r9d, dword ptr [rbp-0x38]
       shr      r9d, 16
       movzx    r9, r9b
       mov      eax, dword ptr [rbp-0x34]
       or       eax, dword ptr [rbp-0x2C]
       jne      G_M000_IG21
       cmp      dword ptr [rbp-0x3C], 0
       jne      G_M000_IG20
       mov      edi, dword ptr [rbp-0x30]
       mov      esi, edx
       imul     rdi, rsi
       cmp      r9d, 28
       jg       G_M000_IG17
 
G_M000_IG10:                ;; offset=0x0116
       mov      qword ptr [rbp-0x30], rdi
 
G_M000_IG11:                ;; offset=0x011A
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, r9d
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG12:                ;; offset=0x0131
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       vmovups  xmm0, xmmword ptr [r15]
       vmovups  xmmword ptr [rbp-0xB0], xmm0
       lea      rdi, [rbp-0xA0]
       lea      rsi, [rbp-0xB0]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0xA0]
       mov      esi, dword ptr [rbp-0x9C]
       mov      rdx, qword ptr [rbp-0x98]
       mov      dword ptr [rbp-0xC0], r14d
       mov      dword ptr [rbp-0xBC], r13d
       mov      qword ptr [rbp-0xB8], r12
       mov      dword ptr [rbp-0xD0], edi
       mov      dword ptr [rbp-0xCC], esi
       mov      qword ptr [rbp-0xC8], rdx
       lea      rdi, [rbp-0xC0]
       lea      rsi, [rbp-0xD0]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r14d, dword ptr [rbp-0xC0]
       mov      r13d, dword ptr [rbp-0xBC]
       mov      r12, qword ptr [rbp-0xB8]
       mov      rax, qword ptr [rbp-0xE8]
       mov      ecx, dword ptr [rbp-0xD4]
 
G_M000_IG13:                ;; offset=0x01D2
       cmp      ecx, dword ptr [rbx+0x14]
       jne      G_M000_IG35
       cmp      eax, dword ptr [rbx+0x10]
       jb       G_M000_IG07
 
G_M000_IG14:                ;; offset=0x01E4
       mov      eax, r13d
       shl      rax, 32
       mov      ecx, r14d
       or       rax, rcx
       mov      rdx, r12
 
G_M000_IG15:                ;; offset=0x01F4
       add      rsp, 200
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG16:                ;; offset=0x0206
       mov      r9d, 0xFFFFFFFF80000000
       neg      edx
       jmp      G_M000_IG09
 
G_M000_IG17:                ;; offset=0x0213
       cmp      r9d, 47
       jg       G_M000_IG34
       add      r9d, -29
       mov      eax, r9d
       mov      rdx, 0x7230677C93B0
       mov      r9, qword ptr [rdx+8*rax]
       mov      rax, rdi
       xor      edx, edx
       div      rdx:rax, r9
       mov      rdx, rax
       imul     rdx, r9
       sub      rdi, rdx
       mov      rdx, rax
       shr      r9, 1
       cmp      rdi, r9
       jb       SHORT G_M000_IG19
       ja       SHORT G_M000_IG18
       test     al, 1
       je       SHORT G_M000_IG19
 
G_M000_IG18:                ;; offset=0x0255
       lea      rdx, [rax+0x01]
 
G_M000_IG19:                ;; offset=0x0259
       mov      r9d, 28
       mov      rdi, rdx
       jmp      G_M000_IG10
 
G_M000_IG20:                ;; offset=0x0267
       mov      edi, dword ptr [rbp-0x30]
       lea      rsi, [rbp-0x70]
       mulx     rdi, rax, rdi
       mov      qword ptr [rsi], rax
       mov      rdx, qword ptr [rbp-0x70]
       mov      qword ptr [rbp-0x60], rdx
       jmp      SHORT G_M000_IG24
 
G_M000_IG21:                ;; offset=0x0280
       cmp      dword ptr [rbp-0x3C], 0
       jne      SHORT G_M000_IG25
       mov      rdx, qword ptr [rbp-0x30]
       mov      rsi, qword ptr [rbp-0xE0]
       mov      edi, esi
       lea      rax, [rbp-0x78]
       mulx     rdi, r10, rdi
       mov      qword ptr [rax], r10
       mov      rdx, qword ptr [rbp-0x78]
       mov      rax, rdi
       mov      qword ptr [rbp-0x60], rdx
       cmp      dword ptr [rbp-0x34], 0
       je       SHORT G_M000_IG23
       mov      eax, esi
       mov      edx, dword ptr [rbp-0x34]
       imul     rax, rdx
       add      rax, rdi
       mov      rdx, rax
       shr      rdx, 32
       je       SHORT G_M000_IG22
       mov      qword ptr [rbp-0x58], rax
       mov      esi, 3
       jmp      G_M000_IG31
 
G_M000_IG22:                ;; offset=0x02D3
       mov      rdi, rax
       jmp      SHORT G_M000_IG24
 
G_M000_IG23:                ;; offset=0x02D8
       mov      rdi, rax
 
G_M000_IG24:                ;; offset=0x02DB
       mov      dword ptr [rbp-0x58], edi
       mov      esi, 2
       jmp      G_M000_IG30
 
G_M000_IG25:                ;; offset=0x02E8
       mov      rdx, qword ptr [rbp-0x30]
       lea      rdi, [rbp-0x80]
       mov      rsi, qword ptr [rbp-0xE0]
       mulx     r10, rax, rsi
       mov      qword ptr [rdi], rax
       mov      rdi, qword ptr [rbp-0x80]
       mov      qword ptr [rbp-0x60], rdi
       cmp      dword ptr [rbp-0x34], 0
       je       SHORT G_M000_IG28
       mov      rdx, qword ptr [rbp-0x30]
       xor      edi, edi
       lea      rax, [rbp-0x88]
       mulx     rdx, r11, rdi
       mov      qword ptr [rax], r11
       mov      rdi, qword ptr [rbp-0x88]
       mov      rax, rdx
       add      r10, rdi
       mov      qword ptr [rbp-0x68], r10
       cmp      r10, rdi
       jae      SHORT G_M000_IG26
       lea      rax, [rdx+0x01]
 
G_M000_IG26:                ;; offset=0x033C
       mov      edi, dword ptr [rbp-0x34]
       lea      r11, [rbp-0x90]
       mov      rdx, rsi
       mulx     rdi, r10, rdi
       mov      qword ptr [r11], r10
       mov      rsi, qword ptr [rbp-0x90]
       add      rax, rdi
       mov      r10, qword ptr [rbp-0x68]
       add      r10, rsi
       cmp      r10, rsi
       jae      SHORT G_M000_IG27
       inc      rax
 
G_M000_IG27:                ;; offset=0x036A
       mov      qword ptr [rbp-0x58], r10
       mov      qword ptr [rbp-0x50], rax
       mov      esi, 5
       jmp      SHORT G_M000_IG30
 
G_M000_IG28:                ;; offset=0x0379
       mov      qword ptr [rbp-0x58], r10
       mov      esi, 3
       jmp      SHORT G_M000_IG30
 
G_M000_IG29:                ;; offset=0x0384
       test     esi, esi
       je       SHORT G_M000_IG34
       dec      esi
 
G_M000_IG30:                ;; offset=0x038A
       lea      rdi, [rbp-0x60]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG29
 
G_M000_IG31:                ;; offset=0x0396
       cmp      esi, 2
       ja       SHORT G_M000_IG32
       cmp      r9d, 28
       jle      SHORT G_M000_IG33
 
G_M000_IG32:                ;; offset=0x03A1
       lea      rdi, [rbp-0x60]
       mov      edx, r9d
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      r9d, eax
 
G_M000_IG33:                ;; offset=0x03B1
       mov      rdi, qword ptr [rbp-0x60]
       mov      qword ptr [rbp-0x30], rdi
       mov      edi, dword ptr [rbp-0x58]
       mov      dword ptr [rbp-0x34], edi
       jmp      G_M000_IG11
 
G_M000_IG34:                ;; offset=0x03C4
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      G_M000_IG12
 
G_M000_IG35:                ;; offset=0x03D2
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG36:                ;; offset=0x03D9
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 991

