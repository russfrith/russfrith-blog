; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 240
       lea      rbp, [rsp+0xF0]
       vxorps   xmm8, xmm8, xmm8
       mov      rax, -192
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x003B
       mov      dword ptr [rbp-0xD0], 0x3E8
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x58], rax
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rax, gword ptr [rbp-0x58]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x773A7A219318
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x773A78DD0028
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
 
G_M000_IG03:                ;; offset=0x00A5
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00AA
       mov      rdi, 0x773A7A219420
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rax
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x773A7A219428
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x773A78DD0038
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      gword ptr [rbp-0x50], rax
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0x78], xmm0
       mov      rdi, gword ptr [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_UnitPrice():System.Decimal:this]
       mov      qword ptr [rbp-0x68], rax
       mov      qword ptr [rbp-0x60], rdx
       mov      rdi, gword ptr [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_Quantity():int:this]
       mov      edi, eax
       call     [System.Decimal:op_Implicit(int):System.Decimal]
       mov      qword ptr [rbp-0x88], rax
       mov      qword ptr [rbp-0x80], rdx
       mov      rdx, qword ptr [rbp-0x88]
       mov      rcx, qword ptr [rbp-0x80]
       mov      rdi, qword ptr [rbp-0x68]
       mov      rsi, qword ptr [rbp-0x60]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x98], rax
       mov      qword ptr [rbp-0x90], rdx
       mov      rdx, qword ptr [rbp-0x98]
       mov      rcx, qword ptr [rbp-0x90]
       mov      rdi, qword ptr [rbp-0x78]
       mov      rsi, qword ptr [rbp-0x70]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA8], rax
       mov      qword ptr [rbp-0xA0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xA8]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x019B
       mov      eax, dword ptr [rbp-0xD0]
       dec      eax
       mov      dword ptr [rbp-0xD0], eax
       cmp      dword ptr [rbp-0xD0], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01B2
       lea      rdi, [rbp-0xD0]
       mov      esi, 58
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01C3
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x773A7A219530
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x773A78DD0030
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x020E
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x0214
       mov      rdi, 0x773A7A21974C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x022B
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x0234
       push     rax
 
G_M000_IG12:                ;; offset=0x0235
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG13
       mov      rdi, 0x773A7A219638
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC8], rax
       mov      rdi, gword ptr [rbp-0xC8]
       mov      rsi, 0x773A7A219640
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC8]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      r11, 0x773A78DD0040
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG13:                ;; offset=0x028E
       mov      rdi, 0x773A7A219748
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG14:                ;; offset=0x029E
       add      rsp, 8
       ret      
 
; Total bytes of code 675

; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 240
       lea      rbp, [rsp+0xF0]
       vxorps   xmm8, xmm8, xmm8
       mov      rax, -192
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x003B
       mov      dword ptr [rbp-0xD0], 0x3E8
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x58], rax
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rax, gword ptr [rbp-0x58]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x773A7A219318
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x773A78DD0090
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
 
G_M000_IG03:                ;; offset=0x00A5
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00AA
       mov      rdi, 0x773A7A219420
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rax
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x773A7A219428
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x773A78DD00A0
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      gword ptr [rbp-0x50], rax
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0x78], xmm0
       mov      rdi, gword ptr [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_UnitPrice():System.Decimal:this]
       mov      qword ptr [rbp-0x68], rax
       mov      qword ptr [rbp-0x60], rdx
       mov      rdi, gword ptr [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_Quantity():int:this]
       mov      edi, eax
       call     [System.Decimal:op_Implicit(int):System.Decimal]
       mov      qword ptr [rbp-0x88], rax
       mov      qword ptr [rbp-0x80], rdx
       mov      rdx, qword ptr [rbp-0x88]
       mov      rcx, qword ptr [rbp-0x80]
       mov      rdi, qword ptr [rbp-0x68]
       mov      rsi, qword ptr [rbp-0x60]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x98], rax
       mov      qword ptr [rbp-0x90], rdx
       mov      rdx, qword ptr [rbp-0x98]
       mov      rcx, qword ptr [rbp-0x90]
       mov      rdi, qword ptr [rbp-0x78]
       mov      rsi, qword ptr [rbp-0x70]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA8], rax
       mov      qword ptr [rbp-0xA0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xA8]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x019B
       mov      eax, dword ptr [rbp-0xD0]
       dec      eax
       mov      dword ptr [rbp-0xD0], eax
       cmp      dword ptr [rbp-0xD0], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01B2
       lea      rdi, [rbp-0xD0]
       mov      esi, 58
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01C3
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x773A7A219530
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x773A78DD0098
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x020E
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x0214
       mov      rdi, 0x773A7A21974C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x022B
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x0234
       push     rax
 
G_M000_IG12:                ;; offset=0x0235
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG13
       mov      rdi, 0x773A7A219638
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC8], rax
       mov      rdi, gword ptr [rbp-0xC8]
       mov      rsi, 0x773A7A219640
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC8]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      r11, 0x773A78DD00A8
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG13:                ;; offset=0x028E
       mov      rdi, 0x773A7A219748
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG14:                ;; offset=0x029E
       add      rsp, 8
       ret      
 
; Total bytes of code 675

; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 59976
; 4 inlinees with PGO data; 67 single block inlinees; 5 inlinees without PGO data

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
 
G_M000_IG02:                ;; offset=0x002B
       mov      rbx, gword ptr [rdi+0x10]
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      rdi, 0x773A7A1027F8
       cmp      qword ptr [rbx], rdi
       jne      G_M000_IG52
       cmp      dword ptr [rbx+0x10], 0
       je       G_M000_IG51
       mov      rdi, 0x773A7A219E60
       call     CORINFO_HELP_NEWSFAST
       mov      r12, rax
       mov      eax, dword ptr [rbx+0x14]
       mov      dword ptr [rbp-0xB4], eax
       lea      rdi, bword ptr [r12+0x08]
       mov      rsi, rbx
       call     CORINFO_HELP_ASSIGN_REF
       xor      rdi, rdi
       mov      gword ptr [r12+0x10], rdi
       mov      ebx, dword ptr [rbp-0xB4]
       mov      dword ptr [r12+0x18], ebx
 
G_M000_IG03:                ;; offset=0x008F
       mov      dword ptr [r12+0x1C], edi
 
G_M000_IG04:                ;; offset=0x0094
       mov      gword ptr [rbp-0xC0], r12
 
G_M000_IG05:                ;; offset=0x009B
       mov      rdi, 0x773A7A219E60
       mov      r12, gword ptr [rbp-0xC0]
       cmp      qword ptr [r12], rdi
       jne      G_M000_IG46
       lea      rbx, bword ptr [r12+0x08]
       mov      rdi, gword ptr [rbx]
       mov      rsi, rdi
       mov      eax, dword ptr [rbx+0x10]
       cmp      eax, dword ptr [rdi+0x14]
       jne      G_M000_IG47
       mov      edi, dword ptr [rbx+0x14]
       cmp      edi, dword ptr [rsi+0x10]
       jae      G_M000_IG43
 
G_M000_IG06:                ;; offset=0x00D9
       mov      rsi, gword ptr [rsi+0x08]
       cmp      edi, dword ptr [rsi+0x08]
       jae      G_M000_IG48
       mov      edi, edi
       mov      rsi, gword ptr [rsi+8*rdi+0x10]
       lea      rdi, bword ptr [rbx+0x08]
       call     CORINFO_HELP_ASSIGN_REF
       inc      dword ptr [rbx+0x14]
       mov      rbx, gword ptr [r12+0x10]
 
G_M000_IG07:                ;; offset=0x00FE
       mov      edx, dword ptr [rbx+0x18]
       mov      edi, dword ptr [rbx+0x1C]
       mov      rsi, qword ptr [rbx+0x20]
       mov      eax, dword ptr [rbx+0x10]
       test     eax, eax
       jl       G_M000_IG45
 
G_M000_IG08:                ;; offset=0x0113
       xor      ecx, ecx
 
G_M000_IG09:                ;; offset=0x0115
       mov      eax, eax
       mov      dword ptr [rbp-0x38], edx
       mov      dword ptr [rbp-0x34], edi
       mov      qword ptr [rbp-0x30], rsi
       mov      dword ptr [rbp-0x48], ecx
       xor      edx, edx
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], rax
       add      ecx, dword ptr [rbp-0x38]
       shr      ecx, 16
       movzx    rdx, cl
       mov      dword ptr [rbp-0x4C], edx
       mov      edi, dword ptr [rbp-0x34]
       or       edi, dword ptr [rbp-0x2C]
       je       G_M000_IG21
 
G_M000_IG10:                ;; offset=0x0145
       cmp      dword ptr [rbp-0x3C], 0
       je       G_M000_IG18
 
G_M000_IG11:                ;; offset=0x014F
       mov      rdx, qword ptr [rbp-0x30]
       lea      rdi, [rbp-0x80]
       mulx     rcx, rsi, rax
       mov      qword ptr [rdi], rsi
       mov      rdi, qword ptr [rbp-0x80]
       mov      qword ptr [rbp-0x68], rdi
       cmp      dword ptr [rbp-0x34], 0
       jne      SHORT G_M000_IG13
 
G_M000_IG12:                ;; offset=0x016D
       mov      qword ptr [rbp-0x60], rcx
       mov      esi, 3
       jmp      G_M000_IG24
 
G_M000_IG13:                ;; offset=0x017B
       mov      rdx, qword ptr [rbp-0x30]
       xor      edi, edi
       lea      rsi, [rbp-0x88]
       mulx     rdx, r8, rdi
       mov      qword ptr [rsi], r8
       mov      rdi, qword ptr [rbp-0x88]
       mov      rsi, rdx
       add      rcx, rdi
       cmp      rcx, rdi
       jae      SHORT G_M000_IG15
 
G_M000_IG14:                ;; offset=0x01A2
       lea      rsi, [rdx+0x01]
 
G_M000_IG15:                ;; offset=0x01A6
       mov      edi, dword ptr [rbp-0x34]
       lea      r8, [rbp-0x90]
       mov      rdx, rax
       mulx     rax, r9, rdi
       mov      qword ptr [r8], r9
       mov      rdi, qword ptr [rbp-0x90]
       add      rsi, rax
       add      rcx, rdi
       cmp      rcx, rdi
       jae      SHORT G_M000_IG17
 
G_M000_IG16:                ;; offset=0x01CD
       inc      rsi
 
G_M000_IG17:                ;; offset=0x01D0
       mov      qword ptr [rbp-0x60], rcx
       mov      qword ptr [rbp-0x58], rsi
       mov      esi, 5
       jmp      SHORT G_M000_IG24
 
G_M000_IG18:                ;; offset=0x01DF
       mov      rdx, qword ptr [rbp-0x30]
       mov      edi, eax
       lea      rsi, [rbp-0x78]
       mulx     rdi, rcx, rdi
       mov      qword ptr [rsi], rcx
       mov      rdx, qword ptr [rbp-0x78]
       mov      rsi, rdi
       mov      qword ptr [rbp-0x68], rdx
       cmp      dword ptr [rbp-0x34], 0
       je       SHORT G_M000_IG23
 
G_M000_IG19:                ;; offset=0x0202
       mov      esi, eax
       mov      eax, dword ptr [rbp-0x34]
       imul     rsi, rax
       add      rsi, rdi
       mov      rdx, rsi
       shr      rdx, 32
       je       SHORT G_M000_IG23
 
G_M000_IG20:                ;; offset=0x0217
       mov      qword ptr [rbp-0x60], rsi
       mov      esi, 3
       jmp      SHORT G_M000_IG30
 
G_M000_IG21:                ;; offset=0x0222
       cmp      dword ptr [rbp-0x3C], 0
       je       G_M000_IG34
 
G_M000_IG22:                ;; offset=0x022C
       mov      esi, dword ptr [rbp-0x30]
       lea      rdi, [rbp-0x70]
       mov      rdx, rax
       mulx     rsi, rcx, rsi
       mov      qword ptr [rdi], rcx
       mov      rdi, qword ptr [rbp-0x70]
       mov      qword ptr [rbp-0x68], rdi
 
G_M000_IG23:                ;; offset=0x0246
       mov      dword ptr [rbp-0x60], esi
       mov      esi, 2
 
G_M000_IG24:                ;; offset=0x024E
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       jne      SHORT G_M000_IG27
 
G_M000_IG25:                ;; offset=0x025A
       test     esi, esi
       je       G_M000_IG36
 
G_M000_IG26:                ;; offset=0x0262
       dec      esi
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG25
 
G_M000_IG27:                ;; offset=0x0270
       cmp      esi, 2
       ja       SHORT G_M000_IG30
 
G_M000_IG28:                ;; offset=0x0275
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG31
 
G_M000_IG29:                ;; offset=0x027D
       mov      dword ptr [rbp-0x4C], edx
 
G_M000_IG30:                ;; offset=0x0280
       lea      rdi, [rbp-0x68]
       mov      edx, dword ptr [rbp-0x4C]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG31:                ;; offset=0x028F
       mov      rax, qword ptr [rbp-0x68]
       mov      qword ptr [rbp-0x30], rax
       mov      eax, dword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x34], eax
 
G_M000_IG32:                ;; offset=0x029D
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG33:                ;; offset=0x02B3
       mov      dword ptr [rbp-0xA0], r15d
       mov      dword ptr [rbp-0x9C], r14d
       mov      qword ptr [rbp-0x98], r13
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0xB0], xmm0
       lea      rdi, [rbp-0xA0]
       lea      rsi, [rbp-0xB0]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0xA0]
       mov      r14d, dword ptr [rbp-0x9C]
       mov      r13, qword ptr [rbp-0x98]
       jmp      G_M000_IG05
 
G_M000_IG34:                ;; offset=0x0305
       mov      edi, dword ptr [rbp-0x30]
       mov      esi, eax
       imul     rdi, rsi
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG42
 
G_M000_IG35:                ;; offset=0x0316
       cmp      edx, 47
       mov      dword ptr [rbp-0x4C], edx
       jle      SHORT G_M000_IG37
 
G_M000_IG36:                ;; offset=0x031E
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      SHORT G_M000_IG33
 
G_M000_IG37:                ;; offset=0x0329
       mov      edx, dword ptr [rbp-0x4C]
       add      edx, -29
       mov      eax, edx
       mov      rdx, 0x773A78EB93B0
       mov      rsi, qword ptr [rdx+8*rax]
       mov      rax, rdi
       xor      edx, edx
       div      rdx:rax, rsi
       mov      rdx, rax
       imul     rdx, rsi
       sub      rdi, rdx
       mov      rdx, rax
       shr      rsi, 1
       cmp      rdi, rsi
       jb       SHORT G_M000_IG41
 
G_M000_IG38:                ;; offset=0x035C
       cmp      rdi, rsi
       ja       SHORT G_M000_IG40
 
G_M000_IG39:                ;; offset=0x0361
       test     al, 1
       je       SHORT G_M000_IG41
 
G_M000_IG40:                ;; offset=0x0365
       lea      rdx, [rax+0x01]
 
G_M000_IG41:                ;; offset=0x0369
       mov      edi, 28
       mov      rax, rdx
       mov      edx, edi
       mov      rdi, rax
 
G_M000_IG42:                ;; offset=0x0376
       mov      qword ptr [rbp-0x30], rdi
       jmp      G_M000_IG32
 
G_M000_IG43:                ;; offset=0x037F
       xor      rax, rax
       mov      gword ptr [rbx+0x08], rax
       mov      dword ptr [rbx+0x14], -1
       jmp      SHORT G_M000_IG49
 
G_M000_IG44:                ;; offset=0x038E
       mov      rdi, r12
       mov      r11, 0x773A78DD00C0
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rbx, rax
       jmp      G_M000_IG07
 
G_M000_IG45:                ;; offset=0x03A6
       mov      ecx, 0xFFFFFFFF80000000
       neg      eax
       jmp      G_M000_IG09
 
G_M000_IG46:                ;; offset=0x03B2
       mov      rdi, r12
       mov      r11, 0x773A78DD00B8
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      SHORT G_M000_IG44
       jmp      SHORT G_M000_IG53
 
G_M000_IG47:                ;; offset=0x03C8
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG48:                ;; offset=0x03CF
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
G_M000_IG49:                ;; offset=0x03D5
       mov      eax, r14d
       shl      rax, 32
       mov      ecx, r15d
       or       rax, rcx
       mov      rdx, r13
 
G_M000_IG50:                ;; offset=0x03E5
       add      rsp, 152
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG51:                ;; offset=0x03F7
       mov      rdi, 0x773A7A267220
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       mov      rdi, 0x7736A4000460
       mov      r12, gword ptr [rdi]
       jmp      G_M000_IG04
 
G_M000_IG52:                ;; offset=0x0419
       mov      rdi, rbx
       mov      r11, 0x773A78DD00B0
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      r12, rax
       jmp      G_M000_IG04
 
G_M000_IG53:                ;; offset=0x0431
       mov      rdi, r12
       mov      r11, 0x773A78DD00C8
       call     [r11]System.IDisposable:Dispose():this
       jmp      SHORT G_M000_IG49
 
G_M000_IG54:                ;; offset=0x0443
       push     rax
 
G_M000_IG55:                ;; offset=0x0444
       cmp      gword ptr [rbp-0xC0], 0
       je       SHORT G_M000_IG58
 
G_M000_IG56:                ;; offset=0x044E
       mov      rdi, 0x773A7A219E60
       mov      rax, gword ptr [rbp-0xC0]
       cmp      qword ptr [rax], rdi
       je       SHORT G_M000_IG58
 
G_M000_IG57:                ;; offset=0x0464
       mov      rdi, rax
       mov      r11, 0x773A78DD00C8
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG58:                ;; offset=0x0474
       nop      
 
G_M000_IG59:                ;; offset=0x0475
       add      rsp, 8
       ret      
 
; Total bytes of code 1146

