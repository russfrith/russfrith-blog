; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 160
       lea      rbp, [rsp+0xA0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       vmovdqu  ymmword ptr [rbp-0x60], ymm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0030
       mov      dword ptr [rbp-0x84], 0x3E8
       mov      rdi, 0x7295B8C542A0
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
       nop      
 
G_M000_IG03:                ;; offset=0x0086
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0088
       mov      rdi, 0x7295B8C54418
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7295B8C54078
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x78], rax
       mov      rdi, gword ptr [rbp-0x78]
       mov      rsi, 0x7295B8C54420
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x98], rax
       mov      rdi, gword ptr [rbp-0x98]
       mov      rsi, gword ptr [rbp-0x58]
       mov      r11, 0x7295B75A0020
       call     [r11]OrderLife.ILineAccumulator:Add(OrderLife.OrderLine):this
 
G_M000_IG05:                ;; offset=0x00ED
       mov      eax, dword ptr [rbp-0x84]
       dec      eax
       mov      dword ptr [rbp-0x84], eax
       cmp      dword ptr [rbp-0x84], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0104
       lea      rdi, [rbp-0x84]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x0117
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7295B8C54078
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0133
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x0139
       mov      rdi, 0x7295B8C5452C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x80]
       mov      rsi, 0x7295B8C54530
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0xA0], rax
       mov      rdi, gword ptr [rbp-0xA0]
       mov      r11, 0x7295B75A0028
       call     [r11]OrderLife.ILineAccumulator:get_Subtotal():System.Decimal:this
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG10:                ;; offset=0x0192
       add      rsp, 160
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x019B
       push     rax
 
G_M000_IG12:                ;; offset=0x019C
       mov      rdi, 0x7295B8C54528
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7295B8C54078
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG13:                ;; offset=0x01C0
       add      rsp, 8
       ret      
 
; Total bytes of code 453

; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 160
       lea      rbp, [rsp+0xA0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       vmovdqu  ymmword ptr [rbp-0x60], ymm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0030
       mov      dword ptr [rbp-0x84], 0x3E8
       mov      rdi, 0x7295B8C542A0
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
       nop      
 
G_M000_IG03:                ;; offset=0x0086
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0088
       mov      rdi, 0x7295B8C54418
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7295B8C54078
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x78], rax
       mov      rdi, gword ptr [rbp-0x78]
       mov      rsi, 0x7295B8C54420
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x98], rax
       mov      rdi, gword ptr [rbp-0x98]
       mov      rsi, gword ptr [rbp-0x58]
       mov      r11, 0x7295B75A0088
       call     [r11]OrderLife.ILineAccumulator:Add(OrderLife.OrderLine):this
 
G_M000_IG05:                ;; offset=0x00ED
       mov      eax, dword ptr [rbp-0x84]
       dec      eax
       mov      dword ptr [rbp-0x84], eax
       cmp      dword ptr [rbp-0x84], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0104
       lea      rdi, [rbp-0x84]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x0117
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7295B8C54078
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0133
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x0139
       mov      rdi, 0x7295B8C5452C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x80]
       mov      rsi, 0x7295B8C54530
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0xA0], rax
       mov      rdi, gword ptr [rbp-0xA0]
       mov      r11, 0x7295B75A0090
       call     [r11]OrderLife.ILineAccumulator:get_Subtotal():System.Decimal:this
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG10:                ;; offset=0x0192
       add      rsp, 160
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x019B
       push     rax
 
G_M000_IG12:                ;; offset=0x019C
       mov      rdi, 0x7295B8C54528
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7295B8C54078
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG13:                ;; offset=0x01C0
       add      rsp, 8
       ret      
 
; Total bytes of code 453

; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 90304
; 3 inlinees with PGO data; 65 single block inlinees; 5 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 120
       lea      rbp, [rsp+0xA0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  xmmword ptr [rbp-0x68], xmm8
       xor      edx, edx
       mov      qword ptr [rbp-0x58], rdx
       xor      ebx, ebx
       xor      r15d, r15d
 
G_M000_IG02:                ;; offset=0x002B
       mov      r14, gword ptr [rdi+0x10]
       mov      r13d, dword ptr [r14+0x14]
       xor      r12d, r12d
 
G_M000_IG03:                ;; offset=0x0036
       cmp      r12d, dword ptr [r14+0x10]
       jae      G_M000_IG09
 
G_M000_IG04:                ;; offset=0x0040
       mov      rax, gword ptr [r14+0x08]
       cmp      r12d, dword ptr [rax+0x08]
       jae      G_M000_IG32
       mov      rax, gword ptr [rax+8*r12+0x10]
       inc      r12d
       mov      qword ptr [rbp-0x90], rdx
       mov      edx, dword ptr [rax+0x18]
       mov      edi, dword ptr [rax+0x1C]
       mov      rsi, qword ptr [rax+0x20]
       mov      eax, dword ptr [rax+0x10]
       test     eax, eax
       jl       G_M000_IG11
       xor      r8d, r8d
 
G_M000_IG05:                ;; offset=0x0075
       mov      r9d, eax
       mov      dword ptr [rbp-0x38], edx
       mov      dword ptr [rbp-0x34], edi
       mov      qword ptr [rbp-0x30], rsi
       mov      dword ptr [rbp-0x48], r8d
       xor      eax, eax
       mov      dword ptr [rbp-0x44], eax
       mov      qword ptr [rbp-0x40], r9
       add      edx, r8d
       shr      edx, 16
       movzx    rdx, dl
       mov      eax, edi
       or       eax, dword ptr [rbp-0x2C]
       jne      G_M000_IG17
       cmp      dword ptr [rbp-0x3C], 0
       jne      G_M000_IG15
       mov      esi, dword ptr [rbp-0x30]
       imul     rsi, r9
       cmp      edx, 28
       jg       G_M000_IG12
 
G_M000_IG06:                ;; offset=0x00BD
       mov      qword ptr [rbp-0x30], rsi
 
G_M000_IG07:                ;; offset=0x00C1
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG08:                ;; offset=0x00D7
       mov      dword ptr [rbp-0x78], ebx
       mov      dword ptr [rbp-0x74], r15d
       mov      rcx, qword ptr [rbp-0x90]
       mov      qword ptr [rbp-0x70], rcx
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0x88], xmm0
       lea      rdi, [rbp-0x78]
       lea      rsi, [rbp-0x88]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      ebx, dword ptr [rbp-0x78]
       mov      r15d, dword ptr [rbp-0x74]
       mov      rdx, qword ptr [rbp-0x70]
       mov      rax, rdx
       cmp      r13d, dword ptr [r14+0x14]
       mov      rdx, rax
       je       G_M000_IG03
       jmp      G_M000_IG31
 
G_M000_IG09:                ;; offset=0x0129
       mov      eax, r15d
       shl      rax, 32
       mov      ecx, ebx
       or       rax, rcx
 
G_M000_IG10:                ;; offset=0x0135
       add      rsp, 120
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x0144
       mov      r8d, 0xFFFFFFFF80000000
       neg      eax
       jmp      G_M000_IG05
 
G_M000_IG12:                ;; offset=0x0151
       cmp      edx, 47
       jg       G_M000_IG30
       add      edx, -29
       mov      eax, edx
       mov      rdx, 0x7295B7755AF8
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
       jb       SHORT G_M000_IG14
       ja       SHORT G_M000_IG13
       test     al, 1
       je       SHORT G_M000_IG14
 
G_M000_IG13:                ;; offset=0x0190
       lea      rdx, [rax+0x01]
 
G_M000_IG14:                ;; offset=0x0194
       mov      dword ptr [rbp-0x4C], 28
       mov      rsi, rdx
       mov      edx, dword ptr [rbp-0x4C]
       jmp      G_M000_IG06
 
G_M000_IG15:                ;; offset=0x01A6
       mov      dword ptr [rbp-0x4C], edx
       mov      eax, dword ptr [rbp-0x30]
       mul      rdx:rax, r9
       mov      qword ptr [rbp-0x68], rax
 
G_M000_IG16:                ;; offset=0x01B3
       mov      dword ptr [rbp-0x60], edx
       mov      esi, 2
       jmp      G_M000_IG25
 
G_M000_IG17:                ;; offset=0x01C0
       cmp      dword ptr [rbp-0x3C], 0
       jne      SHORT G_M000_IG20
       mov      dword ptr [rbp-0x4C], edx
       mov      eax, r9d
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      qword ptr [rbp-0x68], rax
       test     edi, edi
       je       SHORT G_M000_IG19
       mov      esi, r9d
       mov      r9d, edi
       imul     rsi, r9
       add      rsi, rdx
       mov      rax, rsi
       shr      rax, 32
       je       SHORT G_M000_IG18
       mov      qword ptr [rbp-0x60], rsi
       mov      esi, 3
       jmp      G_M000_IG26
 
G_M000_IG18:                ;; offset=0x01FE
       mov      rdx, rsi
       jmp      SHORT G_M000_IG16
 
G_M000_IG19:                ;; offset=0x0203
       mov      rdx, rsi
       jmp      SHORT G_M000_IG16
 
G_M000_IG20:                ;; offset=0x0208
       mov      dword ptr [rbp-0x4C], edx
       mov      rax, r9
       mul      rdx:rax, rsi
       mov      qword ptr [rbp-0x98], rdx
       mov      qword ptr [rbp-0x68], rax
       test     edi, edi
       je       SHORT G_M000_IG23
       xor      eax, eax
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      r8, qword ptr [rbp-0x98]
       add      r8, rax
       cmp      r8, rax
       jae      SHORT G_M000_IG21
       lea      rsi, [rdx+0x01]
 
G_M000_IG21:                ;; offset=0x023B
       mov      eax, edi
       mul      rdx:rax, r9
       add      rsi, rdx
       add      r8, rax
       cmp      r8, rax
       jae      SHORT G_M000_IG22
       inc      rsi
 
G_M000_IG22:                ;; offset=0x024E
       mov      qword ptr [rbp-0x60], r8
       mov      qword ptr [rbp-0x58], rsi
       mov      esi, 5
       jmp      SHORT G_M000_IG25
 
G_M000_IG23:                ;; offset=0x025D
       mov      rdx, qword ptr [rbp-0x98]
       mov      qword ptr [rbp-0x60], rdx
       mov      esi, 3
       jmp      SHORT G_M000_IG25
 
G_M000_IG24:                ;; offset=0x026F
       test     esi, esi
       je       SHORT G_M000_IG30
       dec      esi
 
G_M000_IG25:                ;; offset=0x0275
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG24
 
G_M000_IG26:                ;; offset=0x0281
       cmp      esi, 2
       ja       SHORT G_M000_IG29
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG28
 
G_M000_IG27:                ;; offset=0x028E
       lea      rdi, [rbp-0x68]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG28:                ;; offset=0x029A
       mov      rdi, qword ptr [rbp-0x68]
       mov      qword ptr [rbp-0x30], rdi
       mov      edi, dword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x34], edi
       jmp      G_M000_IG07
 
G_M000_IG29:                ;; offset=0x02AD
       mov      edx, dword ptr [rbp-0x4C]
       jmp      SHORT G_M000_IG27
 
G_M000_IG30:                ;; offset=0x02B2
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      G_M000_IG08
 
G_M000_IG31:                ;; offset=0x02C0
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG32:                ;; offset=0x02C7
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 717

