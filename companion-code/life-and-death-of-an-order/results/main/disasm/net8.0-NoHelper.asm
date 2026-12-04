; Assembly listing for method OrderLife.Variants:NoHelper(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 208
       vzeroupper 
       lea      rbp, [rsp+0xD0]
       vxorps   xmm8, xmm8, xmm8
       mov      rax, -144
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0xD0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0045
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       lea      rsi, [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0xB8], 0x3E8
 
G_M000_IG03:                ;; offset=0x007E
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0083
       mov      rdi, 0x77E1FA8F4440
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x77E1FA8F4278
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x60], rax
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0x80], xmm0
       mov      rdi, gword ptr [rbp-0x60]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_UnitPrice():System.Decimal:this]
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rdi, gword ptr [rbp-0x60]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_Quantity():int:this]
       mov      edi, eax
       call     [System.Decimal:op_Implicit(int):System.Decimal]
       mov      qword ptr [rbp-0x90], rax
       mov      qword ptr [rbp-0x88], rdx
       mov      rdi, qword ptr [rbp-0x70]
       mov      rsi, qword ptr [rbp-0x68]
       mov      rdx, qword ptr [rbp-0x90]
       mov      rcx, qword ptr [rbp-0x88]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA0], rax
       mov      qword ptr [rbp-0x98], rdx
       mov      rdi, qword ptr [rbp-0x80]
       mov      rsi, qword ptr [rbp-0x78]
       mov      rdx, qword ptr [rbp-0xA0]
       mov      rcx, qword ptr [rbp-0x98]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xB0], rax
       mov      qword ptr [rbp-0xA8], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xB0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x014B
       mov      edi, dword ptr [rbp-0xB8]
       dec      edi
       mov      dword ptr [rbp-0xB8], edi
       cmp      dword ptr [rbp-0xB8], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0162
       lea      rdi, [rbp-0xB8]
       mov      esi, 59
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0173
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x77E1FA8F4278
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x018F
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0197
       nop      
 
G_M000_IG10:                ;; offset=0x0198
       mov      rdi, 0x77E1FA8F4448
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x01AF
       add      rsp, 208
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x01B8
       push     rbp
       sub      rsp, 16
       vzeroupper 
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xD0]
 
G_M000_IG13:                ;; offset=0x01CE
       mov      rdi, 0x77E1FA8F4444
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x77E1FA8F4278
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x01F2
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 504

; Assembly listing for method OrderLife.Variants:NoHelper(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 208
       vzeroupper 
       lea      rbp, [rsp+0xD0]
       vxorps   xmm8, xmm8, xmm8
       mov      rax, -144
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0xD0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0045
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       lea      rsi, [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0xB8], 0x3E8
 
G_M000_IG03:                ;; offset=0x007E
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0083
       mov      rdi, 0x77E1FA8F4440
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x77E1FA8F4278
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x60], rax
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0x80], xmm0
       mov      rdi, gword ptr [rbp-0x60]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_UnitPrice():System.Decimal:this]
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rdi, gword ptr [rbp-0x60]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_Quantity():int:this]
       mov      edi, eax
       call     [System.Decimal:op_Implicit(int):System.Decimal]
       mov      qword ptr [rbp-0x90], rax
       mov      qword ptr [rbp-0x88], rdx
       mov      rdi, qword ptr [rbp-0x70]
       mov      rsi, qword ptr [rbp-0x68]
       mov      rdx, qword ptr [rbp-0x90]
       mov      rcx, qword ptr [rbp-0x88]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA0], rax
       mov      qword ptr [rbp-0x98], rdx
       mov      rdi, qword ptr [rbp-0x80]
       mov      rsi, qword ptr [rbp-0x78]
       mov      rdx, qword ptr [rbp-0xA0]
       mov      rcx, qword ptr [rbp-0x98]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xB0], rax
       mov      qword ptr [rbp-0xA8], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xB0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x014B
       mov      edi, dword ptr [rbp-0xB8]
       dec      edi
       mov      dword ptr [rbp-0xB8], edi
       cmp      dword ptr [rbp-0xB8], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0162
       lea      rdi, [rbp-0xB8]
       mov      esi, 59
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0173
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x77E1FA8F4278
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x018F
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0197
       nop      
 
G_M000_IG10:                ;; offset=0x0198
       mov      rdi, 0x77E1FA8F4448
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x01AF
       add      rsp, 208
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x01B8
       push     rbp
       sub      rsp, 16
       vzeroupper 
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xD0]
 
G_M000_IG13:                ;; offset=0x01CE
       mov      rdi, 0x77E1FA8F4444
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x77E1FA8F4278
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x01F2
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 504

; Assembly listing for method OrderLife.Variants:NoHelper(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 79616
; 3 inlinees with PGO data; 14 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 88
       lea      rbp, [rsp+0x80]
       xor      eax, eax
       mov      qword ptr [rbp-0x38], rax
       mov      qword ptr [rbp-0x30], rax
 
G_M000_IG02:                ;; offset=0x0020
       xor      ebx, ebx
       xor      r15d, r15d
       xor      r14d, r14d
       mov      r13, gword ptr [rdi+0x10]
       mov      r12d, dword ptr [r13+0x14]
       xor      edi, edi
       jmp      SHORT G_M000_IG06
 
G_M000_IG03:                ;; offset=0x0034
       mov      eax, dword ptr [rsi+0x18]
       mov      ecx, dword ptr [rsi+0x1C]
       mov      rdx, qword ptr [rsi+0x20]
       mov      esi, dword ptr [rsi+0x10]
       test     esi, esi
       jl       G_M000_IG12
 
G_M000_IG04:                ;; offset=0x0049
       xor      r8d, r8d
 
G_M000_IG05:                ;; offset=0x004C
       mov      esi, esi
       mov      dword ptr [rbp-0x48], eax
       mov      dword ptr [rbp-0x44], ecx
       mov      qword ptr [rbp-0x40], rdx
       mov      dword ptr [rbp-0x58], r8d
       xor      eax, eax
       mov      dword ptr [rbp-0x54], eax
       mov      qword ptr [rbp-0x50], rsi
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x48]
       mov      esi, dword ptr [rbp-0x44]
       mov      rdx, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], ebx
       mov      dword ptr [rbp-0x64], r15d
       mov      qword ptr [rbp-0x60], r14
       mov      dword ptr [rbp-0x78], edi
       mov      dword ptr [rbp-0x74], esi
       mov      qword ptr [rbp-0x70], rdx
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      ebx, dword ptr [rbp-0x68]
       mov      r15d, dword ptr [rbp-0x64]
       mov      r14, qword ptr [rbp-0x60]
       mov      edi, dword ptr [rbp-0x7C]
 
G_M000_IG06:                ;; offset=0x00B0
       mov      rsi, r13
       cmp      r12d, dword ptr [rsi+0x14]
       jne      SHORT G_M000_IG11
 
G_M000_IG07:                ;; offset=0x00B9
       mov      esi, dword ptr [r13+0x10]
       cmp      edi, esi
       jae      SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x00C1
       mov      rsi, gword ptr [r13+0x08]
       cmp      edi, dword ptr [rsi+0x08]
       jae      SHORT G_M000_IG13
       mov      eax, edi
       mov      rsi, gword ptr [rsi+8*rax+0x10]
       inc      edi
       mov      dword ptr [rbp-0x7C], edi
       jmp      G_M000_IG03
 
G_M000_IG09:                ;; offset=0x00DB
       mov      dword ptr [rbp-0x38], ebx
       mov      dword ptr [rbp-0x34], r15d
       mov      qword ptr [rbp-0x30], r14
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG10:                ;; offset=0x00EE
       add      rsp, 88
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x00FD
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG12:                ;; offset=0x0104
       mov      r8d, 0xFFFFFFFF80000000
       neg      esi
       jmp      G_M000_IG05
 
G_M000_IG13:                ;; offset=0x0111
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 279

