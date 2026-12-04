; Assembly listing for method OrderLife.Variants:Local(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 144
       lea      rbp, [rsp+0x90]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x80], xmm8
       vmovdqa  xmmword ptr [rbp-0x70], xmm8
       vmovdqa  xmmword ptr [rbp-0x60], xmm8
       vmovdqa  xmmword ptr [rbp-0x50], xmm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      qword ptr [rbp-0x90], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0039
       mov      rdi, 0x79A8BC353D58
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x60]
       call     [OrderLife.LineAccumulator:.ctor():this]
       mov      rdi, gword ptr [rbp-0x60]
       mov      gword ptr [rbp-0x38], rdi
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x80]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0x78], 0x3E8
 
G_M000_IG03:                ;; offset=0x0085
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0087
       mov      rdi, 0x79A8BC354610
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x79A8BC354448
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rdi, gword ptr [rbp-0x38]
       mov      rsi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.LineAccumulator:Add(OrderLife.OrderLine):this]
 
G_M000_IG05:                ;; offset=0x00BE
       mov      edi, dword ptr [rbp-0x78]
       dec      edi
       mov      dword ptr [rbp-0x78], edi
       cmp      dword ptr [rbp-0x78], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x00CC
       lea      rdi, [rbp-0x78]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x00DA
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x79A8BC354448
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      SHORT G_M000_IG04
 
G_M000_IG08:                ;; offset=0x00F2
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x00FA
       nop      
 
G_M000_IG10:                ;; offset=0x00FB
       mov      rdi, 0x79A8BC354618
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x38]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.LineAccumulator:get_Subtotal():System.Decimal:this]
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG11:                ;; offset=0x0126
       add      rsp, 144
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x012F
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x90]
 
G_M000_IG13:                ;; offset=0x0142
       mov      rdi, 0x79A8BC354614
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x79A8BC354448
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x0166
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 364

; Assembly listing for method OrderLife.Variants:Local(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 144
       lea      rbp, [rsp+0x90]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x80], xmm8
       vmovdqa  xmmword ptr [rbp-0x70], xmm8
       vmovdqa  xmmword ptr [rbp-0x60], xmm8
       vmovdqa  xmmword ptr [rbp-0x50], xmm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      qword ptr [rbp-0x90], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0039
       mov      rdi, 0x79A8BC353D58
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x60]
       call     [OrderLife.LineAccumulator:.ctor():this]
       mov      rdi, gword ptr [rbp-0x60]
       mov      gword ptr [rbp-0x38], rdi
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x80]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0x78], 0x3E8
 
G_M000_IG03:                ;; offset=0x0085
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0087
       mov      rdi, 0x79A8BC354610
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x79A8BC354448
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rdi, gword ptr [rbp-0x38]
       mov      rsi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.LineAccumulator:Add(OrderLife.OrderLine):this]
 
G_M000_IG05:                ;; offset=0x00BE
       mov      edi, dword ptr [rbp-0x78]
       dec      edi
       mov      dword ptr [rbp-0x78], edi
       cmp      dword ptr [rbp-0x78], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x00CC
       lea      rdi, [rbp-0x78]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x00DA
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x79A8BC354448
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      SHORT G_M000_IG04
 
G_M000_IG08:                ;; offset=0x00F2
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x00FA
       nop      
 
G_M000_IG10:                ;; offset=0x00FB
       mov      rdi, 0x79A8BC354618
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x38]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.LineAccumulator:get_Subtotal():System.Decimal:this]
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG11:                ;; offset=0x0126
       add      rsp, 144
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x012F
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x90]
 
G_M000_IG13:                ;; offset=0x0142
       mov      rdi, 0x79A8BC354614
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x79A8BC354448
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x0166
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 364

; Assembly listing for method OrderLife.Variants:Local(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 77568
; 3 inlinees with PGO data; 18 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 104
       vzeroupper 
       lea      rbp, [rsp+0x90]
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x001C
       mov      rdi, 0x79A8BC353D58
       call     CORINFO_HELP_NEWSFAST
       mov      r15, rax
       mov      rbx, gword ptr [rbx+0x10]
       mov      r14d, dword ptr [rbx+0x14]
       xor      r13d, r13d
       jmp      G_M000_IG06
 
G_M000_IG03:                ;; offset=0x003E
       mov      r12d, dword ptr [r15+0x10]
       mov      eax, dword ptr [r15+0x14]
       mov      dword ptr [rbp-0x7C], eax
       mov      rcx, qword ptr [r15+0x18]
       mov      qword ptr [rbp-0x88], rcx
       mov      esi, dword ptr [rdi+0x18]
       mov      edx, dword ptr [rdi+0x1C]
       mov      r8, qword ptr [rdi+0x20]
       mov      edi, dword ptr [rdi+0x10]
       test     edi, edi
       jl       G_M000_IG11
 
G_M000_IG04:                ;; offset=0x0069
       xor      r9d, r9d
 
G_M000_IG05:                ;; offset=0x006C
       mov      edi, edi
       mov      dword ptr [rbp-0x48], esi
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], r8
       mov      dword ptr [rbp-0x58], r9d
       xor      esi, esi
       mov      dword ptr [rbp-0x54], esi
       mov      qword ptr [rbp-0x50], rdi
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x48]
       mov      esi, dword ptr [rbp-0x44]
       mov      rdx, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], r12d
       mov      r12d, dword ptr [rbp-0x7C]
       mov      dword ptr [rbp-0x64], r12d
       mov      r12, qword ptr [rbp-0x88]
       mov      qword ptr [rbp-0x60], r12
       mov      dword ptr [rbp-0x78], edi
       mov      dword ptr [rbp-0x74], esi
       mov      qword ptr [rbp-0x70], rdx
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       vmovups  xmm0, xmmword ptr [rbp-0x68]
       vmovups  xmmword ptr [r15+0x10], xmm0
       inc      dword ptr [r15+0x08]
 
G_M000_IG06:                ;; offset=0x00DD
       mov      rdi, rbx
       cmp      r14d, dword ptr [rdi+0x14]
       jne      SHORT G_M000_IG12
 
G_M000_IG07:                ;; offset=0x00E6
       mov      edi, dword ptr [rbx+0x10]
       cmp      r13d, edi
       jae      SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x00EE
       mov      rdi, gword ptr [rbx+0x08]
       cmp      r13d, dword ptr [rdi+0x08]
       jae      SHORT G_M000_IG13
       mov      esi, r13d
       mov      rdi, gword ptr [rdi+8*rsi+0x10]
       inc      r13d
       jmp      G_M000_IG03
 
G_M000_IG09:                ;; offset=0x0108
       vmovups  xmm0, xmmword ptr [r15+0x10]
       vmovups  xmmword ptr [rbp-0x38], xmm0
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG10:                ;; offset=0x011B
       add      rsp, 104
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x012A
       mov      r9d, 0xFFFFFFFF80000000
       neg      edi
       jmp      G_M000_IG05
 
G_M000_IG12:                ;; offset=0x0137
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG13:                ;; offset=0x013E
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 324

