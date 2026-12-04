; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 176
       lea      rbp, [rsp+0xB0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       vmovdqu  ymmword ptr [rbp-0x60], ymm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      qword ptr [rbp-0xB0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0037
       mov      rdi, 0x7B05D4C4F1D0
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x60]
       call     [OrderLife.LineAccumulator:.ctor():this]
       mov      rax, gword ptr [rbp-0x60]
       mov      gword ptr [rbp-0x38], rax
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, gword ptr [rbp-0x90]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0x88], 0x3E8
 
G_M000_IG03:                ;; offset=0x008C
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x008E
       mov      rdi, 0x7B05D4C4F338
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7B05D4C4EFB0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x78], rax
       mov      rdi, gword ptr [rbp-0x78]
       mov      rsi, 0x7B05D4C4F340
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x98], rax
       mov      rdi, gword ptr [rbp-0x98]
       mov      rsi, gword ptr [rbp-0x58]
       mov      r11, 0x7B05D38B0030
       call     [r11]OrderLife.ILineAccumulator:Add(OrderLife.OrderLine):this
 
G_M000_IG05:                ;; offset=0x00F3
       mov      eax, dword ptr [rbp-0x88]
       dec      eax
       mov      dword ptr [rbp-0x88], eax
       cmp      dword ptr [rbp-0x88], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x010A
       lea      rdi, [rbp-0x88]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x011B
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7B05D4C4EFB0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():ubyte:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0137
       mov      rdi, rsp
 
G_M000_IG09:                ;; offset=0x013A
       call     G_M000_IG12
       nop      
 
G_M000_IG10:                ;; offset=0x0140
       mov      rdi, 0x7B05D4C4F44C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x80]
       mov      rsi, 0x7B05D4C4F450
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0xA0], rax
       mov      rdi, gword ptr [rbp-0xA0]
       mov      r11, 0x7B05D38B0038
       call     [r11]OrderLife.ILineAccumulator:get_Subtotal():System.Decimal:this
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG11:                ;; offset=0x0199
       add      rsp, 176
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x01A2
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xB0]
 
G_M000_IG13:                ;; offset=0x01B5
       mov      rdi, 0x7B05D4C4F448
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7B05D4C4EFB0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x01D9
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 479

; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 176
       lea      rbp, [rsp+0xB0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       vmovdqu  ymmword ptr [rbp-0x60], ymm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      qword ptr [rbp-0xB0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0037
       mov      rdi, 0x7B05D4C4F1D0
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x60]
       call     [OrderLife.LineAccumulator:.ctor():this]
       mov      rax, gword ptr [rbp-0x60]
       mov      gword ptr [rbp-0x38], rax
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, gword ptr [rbp-0x90]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0x88], 0x3E8
 
G_M000_IG03:                ;; offset=0x008C
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x008E
       mov      rdi, 0x7B05D4C4F338
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7B05D4C4EFB0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x78], rax
       mov      rdi, gword ptr [rbp-0x78]
       mov      rsi, 0x7B05D4C4F340
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x98], rax
       mov      rdi, gword ptr [rbp-0x98]
       mov      rsi, gword ptr [rbp-0x58]
       mov      r11, 0x7B05D38B0058
       call     [r11]OrderLife.ILineAccumulator:Add(OrderLife.OrderLine):this
 
G_M000_IG05:                ;; offset=0x00F3
       mov      eax, dword ptr [rbp-0x88]
       dec      eax
       mov      dword ptr [rbp-0x88], eax
       cmp      dword ptr [rbp-0x88], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x010A
       lea      rdi, [rbp-0x88]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x011B
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7B05D4C4EFB0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():ubyte:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0137
       mov      rdi, rsp
 
G_M000_IG09:                ;; offset=0x013A
       call     G_M000_IG12
       nop      
 
G_M000_IG10:                ;; offset=0x0140
       mov      rdi, 0x7B05D4C4F44C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x80]
       mov      rsi, 0x7B05D4C4F450
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0xA0], rax
       mov      rdi, gword ptr [rbp-0xA0]
       mov      r11, 0x7B05D38B0060
       call     [r11]OrderLife.ILineAccumulator:get_Subtotal():System.Decimal:this
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG11:                ;; offset=0x0199
       add      rsp, 176
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x01A2
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xB0]
 
G_M000_IG13:                ;; offset=0x01B5
       mov      rdi, 0x7B05D4C4F448
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7B05D4C4EFB0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x01D9
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 479

; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; partially interruptible
; with Dynamic PGO: fgCalledCount is 60064
; 3 inlinees with PGO data; 18 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 120
       lea      rbp, [rsp+0xA0]
       xor      eax, eax
       mov      qword ptr [rbp-0x98], rax
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x90], xmm8
       mov      qword ptr [rbp-0x80], rax
 
G_M000_IG02:                ;; offset=0x0030
       mov      rsi, 0x7B05D4C4F1D0
       mov      qword ptr [rbp-0x98], rsi
       mov      rbx, gword ptr [rdi+0x10]
       mov      r15d, dword ptr [rbx+0x14]
       xor      r14d, r14d
       jmp      G_M000_IG05
 
G_M000_IG03:                ;; offset=0x0051
       mov      r8d, 0xFFFFFFFF80000000
       neg      edi
 
G_M000_IG04:                ;; offset=0x0059
       mov      edi, edi
       mov      dword ptr [rbp-0x48], esi
       mov      dword ptr [rbp-0x44], ecx
       mov      qword ptr [rbp-0x40], rdx
       mov      dword ptr [rbp-0x58], r8d
       xor      esi, esi
       mov      dword ptr [rbp-0x54], esi
       mov      qword ptr [rbp-0x50], rdi
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x48]
       mov      esi, dword ptr [rbp-0x44]
       mov      rdx, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], r13d
       mov      dword ptr [rbp-0x64], r12d
       mov      r13, qword ptr [rbp-0xA0]
       mov      qword ptr [rbp-0x60], r13
       mov      dword ptr [rbp-0x78], edi
       mov      dword ptr [rbp-0x74], esi
       mov      qword ptr [rbp-0x70], rdx
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,ubyte)]
       vmovups  xmm0, xmmword ptr [rbp-0x68]
       vmovups  xmmword ptr [rbp-0x88], xmm0
       mov      eax, dword ptr [rbp-0x90]
       inc      eax
       mov      dword ptr [rbp-0x90], eax
 
G_M000_IG05:                ;; offset=0x00D2
       cmp      r15d, dword ptr [rbx+0x14]
       jne      SHORT G_M000_IG11
 
G_M000_IG06:                ;; offset=0x00D8
       cmp      r14d, dword ptr [rbx+0x10]
       jae      SHORT G_M000_IG09
 
G_M000_IG07:                ;; offset=0x00DE
       mov      rdi, gword ptr [rbx+0x08]
       cmp      r14d, dword ptr [rdi+0x08]
       jae      SHORT G_M000_IG12
       mov      rdi, gword ptr [rdi+8*r14+0x10]
       inc      r14d
       mov      r13d, dword ptr [rbp-0x88]
       mov      r12d, dword ptr [rbp-0x84]
       mov      rax, qword ptr [rbp-0x80]
       mov      qword ptr [rbp-0xA0], rax
       mov      esi, dword ptr [rdi+0x18]
       mov      ecx, dword ptr [rdi+0x1C]
       mov      rdx, qword ptr [rdi+0x20]
       mov      edi, dword ptr [rdi+0x10]
       test     edi, edi
       jl       G_M000_IG03
 
G_M000_IG08:                ;; offset=0x011E
       xor      r8d, r8d
       jmp      G_M000_IG04
 
G_M000_IG09:                ;; offset=0x0126
       vmovups  xmm0, xmmword ptr [rbp-0x88]
       vmovups  xmmword ptr [rbp-0x38], xmm0
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG10:                ;; offset=0x013B
       add      rsp, 120
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x014A
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG12:                ;; offset=0x0151
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 343

