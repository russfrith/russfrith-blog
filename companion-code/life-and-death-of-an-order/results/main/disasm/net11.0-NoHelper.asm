; Assembly listing for method OrderLife.Variants:NoHelper(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 192
       lea      rbp, [rsp+0xC0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xC0], ymm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       vmovdqu  ymmword ptr [rbp-0x60], ymm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0038
       mov      dword ptr [rbp-0xB4], 0x3E8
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
       nop      
 
G_M000_IG03:                ;; offset=0x0072
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0077
       mov      rdi, 0x76AC73D241C0
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x76AC73D23FC0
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
       mov      rdx, qword ptr [rbp-0x90]
       mov      rcx, qword ptr [rbp-0x88]
       mov      rdi, qword ptr [rbp-0x70]
       mov      rsi, qword ptr [rbp-0x68]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA0], rax
       mov      qword ptr [rbp-0x98], rdx
       mov      rdx, qword ptr [rbp-0xA0]
       mov      rcx, qword ptr [rbp-0x98]
       mov      rdi, qword ptr [rbp-0x80]
       mov      rsi, qword ptr [rbp-0x78]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xB0], rax
       mov      qword ptr [rbp-0xA8], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xB0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x013F
       mov      eax, dword ptr [rbp-0xB4]
       dec      eax
       mov      dword ptr [rbp-0xB4], eax
       cmp      dword ptr [rbp-0xB4], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0156
       lea      rdi, [rbp-0xB4]
       mov      esi, 59
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x0169
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x76AC73D23FC0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0185
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x018B
       mov      rdi, 0x76AC73D241C8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x01A2
       add      rsp, 192
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x01AB
       push     rax
 
G_M000_IG12:                ;; offset=0x01AC
       mov      rdi, 0x76AC73D241C4
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x76AC73D23FC0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG13:                ;; offset=0x01D0
       add      rsp, 8
       ret      
 
; Total bytes of code 469

; Assembly listing for method OrderLife.Variants:NoHelper(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 192
       lea      rbp, [rsp+0xC0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xC0], ymm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       vmovdqu  ymmword ptr [rbp-0x60], ymm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0038
       mov      dword ptr [rbp-0xB4], 0x3E8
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
       nop      
 
G_M000_IG03:                ;; offset=0x0072
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0077
       mov      rdi, 0x76AC73D241C0
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x76AC73D23FC0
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
       mov      rdx, qword ptr [rbp-0x90]
       mov      rcx, qword ptr [rbp-0x88]
       mov      rdi, qword ptr [rbp-0x70]
       mov      rsi, qword ptr [rbp-0x68]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA0], rax
       mov      qword ptr [rbp-0x98], rdx
       mov      rdx, qword ptr [rbp-0xA0]
       mov      rcx, qword ptr [rbp-0x98]
       mov      rdi, qword ptr [rbp-0x80]
       mov      rsi, qword ptr [rbp-0x78]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xB0], rax
       mov      qword ptr [rbp-0xA8], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xB0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x013F
       mov      eax, dword ptr [rbp-0xB4]
       dec      eax
       mov      dword ptr [rbp-0xB4], eax
       cmp      dword ptr [rbp-0xB4], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0156
       lea      rdi, [rbp-0xB4]
       mov      esi, 59
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x0169
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x76AC73D23FC0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0185
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x018B
       mov      rdi, 0x76AC73D241C8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x01A2
       add      rsp, 192
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x01AB
       push     rax
 
G_M000_IG12:                ;; offset=0x01AC
       mov      rdi, 0x76AC73D241C4
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x58]
       mov      rsi, 0x76AC73D23FC0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG13:                ;; offset=0x01D0
       add      rsp, 8
       ret      
 
; Total bytes of code 469

; Assembly listing for method OrderLife.Variants:NoHelper(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 94064
; 3 inlinees with PGO data; 61 single block inlinees; 5 inlinees without PGO data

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
       xor      eax, eax
       mov      qword ptr [rbp-0x58], rax
 
G_M000_IG02:                ;; offset=0x0026
       xor      ebx, ebx
       xor      r15d, r15d
       xor      edx, edx
       xor      r14d, r14d
       mov      r13, gword ptr [rdi+0x10]
       mov      r12d, dword ptr [r13+0x14]
 
G_M000_IG03:                ;; offset=0x0038
       xor      eax, eax
 
G_M000_IG04:                ;; offset=0x003A
       cmp      eax, dword ptr [r13+0x10]
       jae      G_M000_IG10
 
G_M000_IG05:                ;; offset=0x0044
       mov      rdx, gword ptr [r13+0x08]
       cmp      eax, dword ptr [rdx+0x08]
       jae      G_M000_IG33
       mov      rdx, gword ptr [rdx+8*rax+0x10]
       inc      eax
       mov      qword ptr [rbp-0x98], rax
       mov      eax, dword ptr [rdx+0x18]
       mov      edi, dword ptr [rdx+0x1C]
       mov      rsi, qword ptr [rdx+0x20]
       mov      edx, dword ptr [rdx+0x10]
       test     edx, edx
       jl       G_M000_IG12
       xor      r8d, r8d
 
G_M000_IG06:                ;; offset=0x0077
       mov      r9d, edx
       mov      dword ptr [rbp-0x38], eax
       mov      dword ptr [rbp-0x34], edi
       mov      qword ptr [rbp-0x30], rsi
       mov      dword ptr [rbp-0x48], r8d
       xor      edx, edx
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], r9
       add      eax, r8d
       shr      eax, 16
       movzx    rdx, al
       mov      eax, edi
       or       eax, dword ptr [rbp-0x2C]
       jne      G_M000_IG18
       cmp      dword ptr [rbp-0x3C], 0
       jne      G_M000_IG16
       mov      esi, dword ptr [rbp-0x30]
       imul     rsi, r9
       cmp      edx, 28
       jg       G_M000_IG13
 
G_M000_IG07:                ;; offset=0x00BF
       mov      qword ptr [rbp-0x30], rsi
 
G_M000_IG08:                ;; offset=0x00C3
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG09:                ;; offset=0x00D9
       mov      dword ptr [rbp-0x78], ebx
       mov      dword ptr [rbp-0x74], r15d
       mov      qword ptr [rbp-0x70], r14
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0x88], xmm0
       lea      rdi, [rbp-0x78]
       lea      rsi, [rbp-0x88]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      ebx, dword ptr [rbp-0x78]
       mov      r15d, dword ptr [rbp-0x74]
       mov      r14, qword ptr [rbp-0x70]
       cmp      r12d, dword ptr [r13+0x14]
       mov      rax, qword ptr [rbp-0x98]
       je       G_M000_IG04
       jmp      G_M000_IG32
 
G_M000_IG10:                ;; offset=0x0125
       mov      eax, r15d
       shl      rax, 32
       mov      ecx, ebx
       or       rax, rcx
       mov      rdx, r14
 
G_M000_IG11:                ;; offset=0x0134
       add      rsp, 120
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0143
       mov      r8d, 0xFFFFFFFF80000000
       neg      edx
       jmp      G_M000_IG06
 
G_M000_IG13:                ;; offset=0x0150
       cmp      edx, 47
       jg       G_M000_IG31
       add      edx, -29
       mov      eax, edx
       mov      rdx, 0x76AC72825AF8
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
 
G_M000_IG14:                ;; offset=0x018F
       lea      rdx, [rax+0x01]
 
G_M000_IG15:                ;; offset=0x0193
       mov      dword ptr [rbp-0x4C], 28
       mov      rsi, rdx
       mov      edx, dword ptr [rbp-0x4C]
       jmp      G_M000_IG07
 
G_M000_IG16:                ;; offset=0x01A5
       mov      dword ptr [rbp-0x4C], edx
       mov      eax, dword ptr [rbp-0x30]
       mul      rdx:rax, r9
       mov      qword ptr [rbp-0x68], rax
 
G_M000_IG17:                ;; offset=0x01B2
       mov      dword ptr [rbp-0x60], edx
       mov      esi, 2
       jmp      G_M000_IG26
 
G_M000_IG18:                ;; offset=0x01BF
       cmp      dword ptr [rbp-0x3C], 0
       jne      SHORT G_M000_IG21
       mov      dword ptr [rbp-0x4C], edx
       mov      eax, r9d
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      qword ptr [rbp-0x68], rax
       test     edi, edi
       je       SHORT G_M000_IG20
       mov      esi, r9d
       mov      r9d, edi
       imul     rsi, r9
       add      rsi, rdx
       mov      rax, rsi
       shr      rax, 32
       je       SHORT G_M000_IG19
       mov      qword ptr [rbp-0x60], rsi
       mov      esi, 3
       jmp      G_M000_IG27
 
G_M000_IG19:                ;; offset=0x01FD
       mov      rdx, rsi
       jmp      SHORT G_M000_IG17
 
G_M000_IG20:                ;; offset=0x0202
       mov      rdx, rsi
       jmp      SHORT G_M000_IG17
 
G_M000_IG21:                ;; offset=0x0207
       mov      dword ptr [rbp-0x4C], edx
       mov      rax, r9
       mul      rdx:rax, rsi
       mov      qword ptr [rbp-0x90], rdx
       mov      qword ptr [rbp-0x68], rax
       test     edi, edi
       je       SHORT G_M000_IG24
       xor      eax, eax
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      r8, qword ptr [rbp-0x90]
       add      r8, rax
       cmp      r8, rax
       jae      SHORT G_M000_IG22
       lea      rsi, [rdx+0x01]
 
G_M000_IG22:                ;; offset=0x023A
       mov      eax, edi
       mul      rdx:rax, r9
       add      rsi, rdx
       add      r8, rax
       cmp      r8, rax
       jae      SHORT G_M000_IG23
       inc      rsi
 
G_M000_IG23:                ;; offset=0x024D
       mov      qword ptr [rbp-0x60], r8
       mov      qword ptr [rbp-0x58], rsi
       mov      esi, 5
       jmp      SHORT G_M000_IG26
 
G_M000_IG24:                ;; offset=0x025C
       mov      rdx, qword ptr [rbp-0x90]
       mov      qword ptr [rbp-0x60], rdx
       mov      esi, 3
       jmp      SHORT G_M000_IG26
 
G_M000_IG25:                ;; offset=0x026E
       test     esi, esi
       je       SHORT G_M000_IG31
       dec      esi
 
G_M000_IG26:                ;; offset=0x0274
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG25
 
G_M000_IG27:                ;; offset=0x0280
       cmp      esi, 2
       ja       SHORT G_M000_IG30
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG29
 
G_M000_IG28:                ;; offset=0x028D
       lea      rdi, [rbp-0x68]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG29:                ;; offset=0x0299
       mov      rdi, qword ptr [rbp-0x68]
       mov      qword ptr [rbp-0x30], rdi
       mov      edi, dword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x34], edi
       jmp      G_M000_IG08
 
G_M000_IG30:                ;; offset=0x02AC
       mov      edx, dword ptr [rbp-0x4C]
       jmp      SHORT G_M000_IG28
 
G_M000_IG31:                ;; offset=0x02B1
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      G_M000_IG09
 
G_M000_IG32:                ;; offset=0x02BF
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG33:                ;; offset=0x02C6
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 716

