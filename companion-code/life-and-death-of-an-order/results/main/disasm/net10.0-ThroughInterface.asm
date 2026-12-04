; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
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
       mov      dword ptr [rbp-0x88], 0x3E8
       mov      rdi, 0x778286639B60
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
       mov      rdi, 0x778286639CC8
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x778286639948
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x78], rax
       mov      rdi, gword ptr [rbp-0x78]
       mov      rsi, 0x778286639CD0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x98], rax
       mov      rdi, gword ptr [rbp-0x98]
       mov      rsi, gword ptr [rbp-0x58]
       mov      r11, 0x7782851F0028
       call     [r11]OrderLife.ILineAccumulator:Add(OrderLife.OrderLine):this
 
G_M000_IG05:                ;; offset=0x00ED
       mov      eax, dword ptr [rbp-0x88]
       dec      eax
       mov      dword ptr [rbp-0x88], eax
       cmp      dword ptr [rbp-0x88], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0104
       lea      rdi, [rbp-0x88]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0115
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x778286639948
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0131
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x0137
       mov      rdi, 0x778286639DDC
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x80]
       mov      rsi, 0x778286639DE0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0xA0], rax
       mov      rdi, gword ptr [rbp-0xA0]
       mov      r11, 0x7782851F0030
       call     [r11]OrderLife.ILineAccumulator:get_Subtotal():System.Decimal:this
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG10:                ;; offset=0x0190
       add      rsp, 160
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x0199
       push     rax
 
G_M000_IG12:                ;; offset=0x019A
       mov      rdi, 0x778286639DD8
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x778286639948
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG13:                ;; offset=0x01BE
       add      rsp, 8
       ret      
 
; Total bytes of code 451

; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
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
       mov      dword ptr [rbp-0x88], 0x3E8
       mov      rdi, 0x778286639B60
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
       mov      rdi, 0x778286639CC8
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x778286639948
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x78], rax
       mov      rdi, gword ptr [rbp-0x78]
       mov      rsi, 0x778286639CD0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x98], rax
       mov      rdi, gword ptr [rbp-0x98]
       mov      rsi, gword ptr [rbp-0x58]
       mov      r11, 0x7782851F0080
       call     [r11]OrderLife.ILineAccumulator:Add(OrderLife.OrderLine):this
 
G_M000_IG05:                ;; offset=0x00ED
       mov      eax, dword ptr [rbp-0x88]
       dec      eax
       mov      dword ptr [rbp-0x88], eax
       cmp      dword ptr [rbp-0x88], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0104
       lea      rdi, [rbp-0x88]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0115
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x778286639948
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0131
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x0137
       mov      rdi, 0x778286639DDC
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x80], rax
       mov      rdi, gword ptr [rbp-0x80]
       mov      rsi, 0x778286639DE0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0xA0], rax
       mov      rdi, gword ptr [rbp-0xA0]
       mov      r11, 0x7782851F0088
       call     [r11]OrderLife.ILineAccumulator:get_Subtotal():System.Decimal:this
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG10:                ;; offset=0x0190
       add      rsp, 160
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x0199
       push     rax
 
G_M000_IG12:                ;; offset=0x019A
       mov      rdi, 0x778286639DD8
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x778286639948
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG13:                ;; offset=0x01BE
       add      rsp, 8
       ret      
 
; Total bytes of code 451

; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 71600
; 3 inlinees with PGO data; 70 single block inlinees; 5 inlinees without PGO data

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
       vmovdqu  ymmword ptr [rbp-0x90], ymm8
       vmovdqu  ymmword ptr [rbp-0x70], ymm8
       xor      edx, edx
       xor      ebx, ebx
       xor      r15d, r15d
 
G_M000_IG02:                ;; offset=0x0032
       mov      r14, gword ptr [rdi+0x10]
       mov      r13d, dword ptr [r14+0x14]
       xor      r12d, r12d
       jmp      G_M000_IG17
 
G_M000_IG03:                ;; offset=0x0042
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      G_M000_IG16
 
G_M000_IG04:                ;; offset=0x0050
       cmp      dword ptr [rbp-0x3C], 0
       je       G_M000_IG32
 
G_M000_IG05:                ;; offset=0x005A
       mov      esi, dword ptr [rbp-0x30]
       lea      rdi, [rbp-0x70]
       mov      rdx, r9
       mulx     rsi, rcx, rsi
       mov      qword ptr [rdi], rcx
       mov      rdi, qword ptr [rbp-0x70]
       mov      qword ptr [rbp-0x68], rdi
 
G_M000_IG06:                ;; offset=0x0074
       mov      dword ptr [rbp-0x60], esi
       mov      esi, 2
 
G_M000_IG07:                ;; offset=0x007C
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       jne      SHORT G_M000_IG10
 
G_M000_IG08:                ;; offset=0x0088
       test     esi, esi
       je       SHORT G_M000_IG03
 
G_M000_IG09:                ;; offset=0x008C
       dec      esi
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG08
 
G_M000_IG10:                ;; offset=0x009A
       cmp      esi, 2
       ja       SHORT G_M000_IG13
 
G_M000_IG11:                ;; offset=0x009F
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG14
 
G_M000_IG12:                ;; offset=0x00A7
       mov      dword ptr [rbp-0x4C], edx
 
G_M000_IG13:                ;; offset=0x00AA
       lea      rdi, [rbp-0x68]
       mov      edx, dword ptr [rbp-0x4C]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG14:                ;; offset=0x00B9
       mov      rax, qword ptr [rbp-0x68]
       mov      qword ptr [rbp-0x30], rax
       mov      eax, dword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x34], eax
 
G_M000_IG15:                ;; offset=0x00C7
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG16:                ;; offset=0x00DD
       mov      dword ptr [rbp-0xA0], ebx
       mov      dword ptr [rbp-0x9C], r15d
       mov      rax, qword ptr [rbp-0xB8]
       mov      qword ptr [rbp-0x98], rax
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0xB0], xmm0
       lea      rdi, [rbp-0xA0]
       lea      rsi, [rbp-0xB0]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      ebx, dword ptr [rbp-0xA0]
       mov      r15d, dword ptr [rbp-0x9C]
       mov      rdx, qword ptr [rbp-0x98]
 
G_M000_IG17:                ;; offset=0x012F
       cmp      r13d, dword ptr [r14+0x14]
       jne      G_M000_IG43
       cmp      r12d, dword ptr [r14+0x10]
       jae      G_M000_IG40
 
G_M000_IG18:                ;; offset=0x0143
       mov      rdi, gword ptr [r14+0x08]
       cmp      r12d, dword ptr [rdi+0x08]
       jae      G_M000_IG44
       mov      rdi, gword ptr [rdi+8*r12+0x10]
       inc      r12d
       mov      qword ptr [rbp-0xB8], rdx
       mov      edx, dword ptr [rdi+0x18]
       mov      esi, dword ptr [rdi+0x1C]
       mov      rcx, qword ptr [rdi+0x20]
       mov      edi, dword ptr [rdi+0x10]
       test     edi, edi
       jl       G_M000_IG42
 
G_M000_IG19:                ;; offset=0x0175
       xor      r8d, r8d
 
G_M000_IG20:                ;; offset=0x0178
       mov      r9d, edi
       mov      dword ptr [rbp-0x38], edx
       mov      dword ptr [rbp-0x34], esi
       mov      qword ptr [rbp-0x30], rcx
       mov      dword ptr [rbp-0x48], r8d
       xor      edx, edx
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], r9
       add      r8d, dword ptr [rbp-0x38]
       shr      r8d, 16
       movzx    rdx, r8b
       mov      dword ptr [rbp-0x4C], edx
       mov      edi, dword ptr [rbp-0x34]
       or       edi, dword ptr [rbp-0x2C]
       je       G_M000_IG04
 
G_M000_IG21:                ;; offset=0x01AD
       cmp      dword ptr [rbp-0x3C], 0
       je       G_M000_IG29
 
G_M000_IG22:                ;; offset=0x01B7
       mov      rdx, qword ptr [rbp-0x30]
       lea      rdi, [rbp-0x80]
       mulx     rcx, rsi, r9
       mov      qword ptr [rdi], rsi
       mov      rdi, qword ptr [rbp-0x80]
       mov      qword ptr [rbp-0x68], rdi
       cmp      dword ptr [rbp-0x34], 0
       jne      SHORT G_M000_IG24
 
G_M000_IG23:                ;; offset=0x01D5
       mov      qword ptr [rbp-0x60], rcx
       mov      esi, 3
       jmp      G_M000_IG07
 
G_M000_IG24:                ;; offset=0x01E3
       mov      rdx, qword ptr [rbp-0x30]
       xor      edi, edi
       lea      rsi, [rbp-0x88]
       mulx     rdx, r8, rdi
       mov      qword ptr [rsi], r8
       mov      rdi, qword ptr [rbp-0x88]
       mov      rsi, rdx
       add      rcx, rdi
       cmp      rcx, rdi
       jae      SHORT G_M000_IG26
 
G_M000_IG25:                ;; offset=0x020A
       lea      rsi, [rdx+0x01]
 
G_M000_IG26:                ;; offset=0x020E
       mov      edi, dword ptr [rbp-0x34]
       lea      r8, [rbp-0x90]
       mov      rdx, r9
       mulx     r9, r10, rdi
       mov      qword ptr [r8], r10
       mov      rdi, qword ptr [rbp-0x90]
       add      rsi, r9
       add      rcx, rdi
       cmp      rcx, rdi
       jae      SHORT G_M000_IG28
 
G_M000_IG27:                ;; offset=0x0235
       inc      rsi
 
G_M000_IG28:                ;; offset=0x0238
       mov      qword ptr [rbp-0x60], rcx
       mov      qword ptr [rbp-0x58], rsi
       mov      esi, 5
       jmp      G_M000_IG07
 
G_M000_IG29:                ;; offset=0x024A
       mov      rdx, qword ptr [rbp-0x30]
       mov      edi, r9d
       lea      rsi, [rbp-0x78]
       mulx     rdi, rcx, rdi
       mov      qword ptr [rsi], rcx
       mov      rdx, qword ptr [rbp-0x78]
       mov      rsi, rdi
       mov      qword ptr [rbp-0x68], rdx
       cmp      dword ptr [rbp-0x34], 0
       je       G_M000_IG06
 
G_M000_IG30:                ;; offset=0x0272
       mov      esi, r9d
       mov      edx, dword ptr [rbp-0x34]
       imul     rsi, rdx
       add      rsi, rdi
       mov      rdx, rsi
       shr      rdx, 32
       je       G_M000_IG06
 
G_M000_IG31:                ;; offset=0x028C
       mov      qword ptr [rbp-0x60], rsi
       mov      esi, 3
       jmp      G_M000_IG13
 
G_M000_IG32:                ;; offset=0x029A
       mov      edi, dword ptr [rbp-0x30]
       mov      esi, r9d
       imul     rdi, rsi
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG39
 
G_M000_IG33:                ;; offset=0x02AC
       cmp      edx, 47
       mov      dword ptr [rbp-0x4C], edx
       jg       G_M000_IG03
 
G_M000_IG34:                ;; offset=0x02B8
       mov      edx, dword ptr [rbp-0x4C]
       add      edx, -29
       mov      rsi, 0x7782852D93B0
       mov      rsi, qword ptr [rsi+8*rdx]
       mov      rax, rdi
       xor      edx, edx
       div      rdx:rax, rsi
       mov      rdx, rax
       imul     rdx, rsi
       sub      rdi, rdx
       mov      rdx, rax
       shr      rsi, 1
       cmp      rdi, rsi
       jb       SHORT G_M000_IG38
 
G_M000_IG35:                ;; offset=0x02E9
       cmp      rdi, rsi
       ja       SHORT G_M000_IG37
 
G_M000_IG36:                ;; offset=0x02EE
       test     al, 1
       je       SHORT G_M000_IG38
 
G_M000_IG37:                ;; offset=0x02F2
       lea      rdx, [rax+0x01]
 
G_M000_IG38:                ;; offset=0x02F6
       mov      edi, 28
       mov      rax, rdx
       mov      edx, edi
       mov      rdi, rax
 
G_M000_IG39:                ;; offset=0x0303
       mov      qword ptr [rbp-0x30], rdi
       jmp      G_M000_IG15
 
G_M000_IG40:                ;; offset=0x030C
       mov      eax, r15d
       shl      rax, 32
       mov      ecx, ebx
       or       rax, rcx
 
G_M000_IG41:                ;; offset=0x0318
       add      rsp, 152
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG42:                ;; offset=0x032A
       mov      r8d, 0xFFFFFFFF80000000
       neg      edi
       jmp      G_M000_IG20
 
G_M000_IG43:                ;; offset=0x0337
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG44:                ;; offset=0x033E
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 836

