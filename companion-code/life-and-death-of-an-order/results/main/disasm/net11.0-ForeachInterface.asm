; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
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
 
G_M000_IG15:                ;; offset=0x001F
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT G_M000_IG15
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x003B
       mov      dword ptr [rbp-0xCC], 0x3E8
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x58], rax
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rax, gword ptr [rbp-0x58]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x74AC53D73E10
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x74AC526C0020
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
 
G_M000_IG03:                ;; offset=0x00A5
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00AA
       mov      rdi, 0x74AC53D73F18
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rax
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x74AC53D73F20
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x74AC526C0030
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
       mov      eax, dword ptr [rbp-0xCC]
       dec      eax
       mov      dword ptr [rbp-0xCC], eax
       cmp      dword ptr [rbp-0xCC], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01B2
       lea      rdi, [rbp-0xCC]
       mov      esi, 58
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x01C5
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x74AC53D74028
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x74AC526C0028
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0210
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x0216
       mov      rdi, 0x74AC53D74244
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x022D
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x0236
       push     rax
 
G_M000_IG12:                ;; offset=0x0237
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG13
       mov      rdi, 0x74AC53D74130
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC8], rax
       mov      rdi, gword ptr [rbp-0xC8]
       mov      rsi, 0x74AC53D74138
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC8]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      r11, 0x74AC526C0038
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG13:                ;; offset=0x0290
       mov      rdi, 0x74AC53D74240
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG14:                ;; offset=0x02A0
       add      rsp, 8
       ret      
 
; Total bytes of code 677

; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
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
 
G_M000_IG15:                ;; offset=0x001F
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT G_M000_IG15
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x003B
       mov      dword ptr [rbp-0xCC], 0x3E8
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x58], rax
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rax, gword ptr [rbp-0x58]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x74AC53D73E10
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x74AC526C0098
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
 
G_M000_IG03:                ;; offset=0x00A5
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00AA
       mov      rdi, 0x74AC53D73F18
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rax
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x74AC53D73F20
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x74AC526C00A8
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
       mov      eax, dword ptr [rbp-0xCC]
       dec      eax
       mov      dword ptr [rbp-0xCC], eax
       cmp      dword ptr [rbp-0xCC], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01B2
       lea      rdi, [rbp-0xCC]
       mov      esi, 58
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x01C5
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x74AC53D74028
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x74AC526C00A0
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0210
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x0216
       mov      rdi, 0x74AC53D74244
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x022D
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x0236
       push     rax
 
G_M000_IG12:                ;; offset=0x0237
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG13
       mov      rdi, 0x74AC53D74130
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC8], rax
       mov      rdi, gword ptr [rbp-0xC8]
       mov      rsi, 0x74AC53D74138
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC8]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      r11, 0x74AC526C00B0
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG13:                ;; offset=0x0290
       mov      rdi, 0x74AC53D74240
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG14:                ;; offset=0x02A0
       add      rsp, 8
       ret      
 
; Total bytes of code 677

; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 99664
; 4 inlinees with PGO data; 62 single block inlinees; 5 inlinees without PGO data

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
       mov      rbx, gword ptr [rdi+0x10]
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      rdi, 0x74AC53B3DA58
       cmp      qword ptr [rbx], rdi
       jne      G_M000_IG40
       cmp      dword ptr [rbx+0x10], 0
       je       G_M000_IG39
       mov      rdi, 0x74AC53D745D8
       call     CORINFO_HELP_NEWSFAST
       mov      r12, rax
       mov      eax, dword ptr [rbx+0x14]
       mov      dword ptr [rbp-0x8C], eax
       lea      rdi, bword ptr [r12+0x08]
       mov      rsi, rbx
       call     CORINFO_HELP_ASSIGN_REF
       xor      rdi, rdi
       mov      gword ptr [r12+0x10], rdi
       mov      ebx, dword ptr [rbp-0x8C]
       mov      dword ptr [r12+0x18], ebx
 
G_M000_IG03:                ;; offset=0x008A
       mov      dword ptr [r12+0x1C], edi
 
G_M000_IG04:                ;; offset=0x008F
       mov      gword ptr [rbp-0xA0], r12
 
G_M000_IG05:                ;; offset=0x0096
       mov      rdi, 0x74AC53D745D8
       mov      r12, gword ptr [rbp-0xA0]
       cmp      qword ptr [r12], rdi
       jne      G_M000_IG34
       lea      rbx, bword ptr [r12+0x08]
       mov      rdi, gword ptr [rbx]
       mov      rsi, rdi
       mov      eax, dword ptr [rbx+0x10]
       cmp      eax, dword ptr [rdi+0x14]
       jne      G_M000_IG35
       mov      edi, dword ptr [rbx+0x14]
       cmp      edi, dword ptr [rsi+0x10]
       jae      G_M000_IG12
 
G_M000_IG06:                ;; offset=0x00D4
       mov      rsi, gword ptr [rsi+0x08]
       cmp      edi, dword ptr [rsi+0x08]
       jae      G_M000_IG36
       mov      edi, edi
       mov      rsi, gword ptr [rsi+8*rdi+0x10]
       lea      rdi, bword ptr [rbx+0x08]
       call     CORINFO_HELP_ASSIGN_REF
       inc      dword ptr [rbx+0x14]
       mov      rbx, gword ptr [r12+0x10]
 
G_M000_IG07:                ;; offset=0x00F9
       mov      eax, dword ptr [rbx+0x18]
       mov      edi, dword ptr [rbx+0x1C]
       mov      rsi, qword ptr [rbx+0x20]
       mov      edx, dword ptr [rbx+0x10]
       test     edx, edx
       jl       G_M000_IG14
       xor      ecx, ecx
 
G_M000_IG08:                ;; offset=0x0110
       mov      r8d, edx
       mov      dword ptr [rbp-0x38], eax
       mov      dword ptr [rbp-0x34], edi
       mov      qword ptr [rbp-0x30], rsi
       mov      dword ptr [rbp-0x48], ecx
       xor      edx, edx
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], r8
       add      eax, ecx
       shr      eax, 16
       movzx    rdx, al
       mov      eax, edi
       or       eax, dword ptr [rbp-0x2C]
       jne      G_M000_IG20
       cmp      dword ptr [rbp-0x3C], 0
       jne      G_M000_IG18
       mov      esi, dword ptr [rbp-0x30]
       imul     rsi, r8
       cmp      edx, 28
       jg       G_M000_IG15
 
G_M000_IG09:                ;; offset=0x0156
       mov      qword ptr [rbp-0x30], rsi
 
G_M000_IG10:                ;; offset=0x015A
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG11:                ;; offset=0x0170
       mov      dword ptr [rbp-0x78], r15d
       mov      dword ptr [rbp-0x74], r14d
       mov      qword ptr [rbp-0x70], r13
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0x88], xmm0
       lea      rdi, [rbp-0x78]
       lea      rsi, [rbp-0x88]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0x78]
       mov      r14d, dword ptr [rbp-0x74]
       mov      r13, qword ptr [rbp-0x70]
       jmp      G_M000_IG05
 
G_M000_IG12:                ;; offset=0x01AD
       xor      rax, rax
       mov      gword ptr [rbx+0x08], rax
       mov      dword ptr [rbx+0x14], -1
       jmp      G_M000_IG37
 
G_M000_IG13:                ;; offset=0x01BF
       mov      rdi, r12
       mov      r11, 0x74AC526C00C8
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rbx, rax
       jmp      G_M000_IG07
 
G_M000_IG14:                ;; offset=0x01D7
       mov      ecx, 0xFFFFFFFF80000000
       neg      edx
       jmp      G_M000_IG08
 
G_M000_IG15:                ;; offset=0x01E3
       cmp      edx, 47
       jg       G_M000_IG33
       add      edx, -29
       mov      eax, edx
       mov      rdx, 0x74AC52875AF8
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
       jb       SHORT G_M000_IG17
       ja       SHORT G_M000_IG16
       test     al, 1
       je       SHORT G_M000_IG17
 
G_M000_IG16:                ;; offset=0x0222
       lea      rdx, [rax+0x01]
 
G_M000_IG17:                ;; offset=0x0226
       mov      dword ptr [rbp-0x4C], 28
       mov      rsi, rdx
       mov      edx, dword ptr [rbp-0x4C]
       jmp      G_M000_IG09
 
G_M000_IG18:                ;; offset=0x0238
       mov      dword ptr [rbp-0x4C], edx
       mov      eax, dword ptr [rbp-0x30]
       mul      rdx:rax, r8
       mov      qword ptr [rbp-0x68], rax
 
G_M000_IG19:                ;; offset=0x0245
       mov      dword ptr [rbp-0x60], edx
       mov      esi, 2
       jmp      G_M000_IG28
 
G_M000_IG20:                ;; offset=0x0252
       cmp      dword ptr [rbp-0x3C], 0
       jne      SHORT G_M000_IG23
       mov      dword ptr [rbp-0x4C], edx
       mov      eax, r8d
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      qword ptr [rbp-0x68], rax
       test     edi, edi
       je       SHORT G_M000_IG22
       mov      esi, r8d
       mov      r8d, edi
       imul     rsi, r8
       add      rsi, rdx
       mov      rax, rsi
       shr      rax, 32
       je       SHORT G_M000_IG21
       mov      qword ptr [rbp-0x60], rsi
       mov      esi, 3
       jmp      G_M000_IG29
 
G_M000_IG21:                ;; offset=0x0290
       mov      rdx, rsi
       jmp      SHORT G_M000_IG19
 
G_M000_IG22:                ;; offset=0x0295
       mov      rdx, rsi
       jmp      SHORT G_M000_IG19
 
G_M000_IG23:                ;; offset=0x029A
       mov      dword ptr [rbp-0x4C], edx
       mov      rax, r8
       mul      rdx:rax, rsi
       mov      qword ptr [rbp-0x98], rdx
       mov      qword ptr [rbp-0x68], rax
       test     edi, edi
       je       SHORT G_M000_IG26
       xor      eax, eax
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      rcx, qword ptr [rbp-0x98]
       add      rcx, rax
       cmp      rcx, rax
       jae      SHORT G_M000_IG24
       lea      rsi, [rdx+0x01]
 
G_M000_IG24:                ;; offset=0x02CD
       mov      eax, edi
       mul      rdx:rax, r8
       add      rsi, rdx
       add      rcx, rax
       cmp      rcx, rax
       jae      SHORT G_M000_IG25
       inc      rsi
 
G_M000_IG25:                ;; offset=0x02E0
       mov      qword ptr [rbp-0x60], rcx
       mov      qword ptr [rbp-0x58], rsi
       mov      esi, 5
       jmp      SHORT G_M000_IG28
 
G_M000_IG26:                ;; offset=0x02EF
       mov      rdx, qword ptr [rbp-0x98]
       mov      qword ptr [rbp-0x60], rdx
       mov      esi, 3
       jmp      SHORT G_M000_IG28
 
G_M000_IG27:                ;; offset=0x0301
       test     esi, esi
       je       SHORT G_M000_IG33
       dec      esi
 
G_M000_IG28:                ;; offset=0x0307
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG27
 
G_M000_IG29:                ;; offset=0x0313
       cmp      esi, 2
       ja       SHORT G_M000_IG32
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG31
 
G_M000_IG30:                ;; offset=0x0320
       lea      rdi, [rbp-0x68]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG31:                ;; offset=0x032C
       mov      rdi, qword ptr [rbp-0x68]
       mov      qword ptr [rbp-0x30], rdi
       mov      edi, dword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x34], edi
       jmp      G_M000_IG10
 
G_M000_IG32:                ;; offset=0x033F
       mov      edx, dword ptr [rbp-0x4C]
       jmp      SHORT G_M000_IG30
 
G_M000_IG33:                ;; offset=0x0344
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      G_M000_IG11
 
G_M000_IG34:                ;; offset=0x0352
       mov      rdi, r12
       mov      r11, 0x74AC526C00C0
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG13
       jmp      SHORT G_M000_IG41
 
G_M000_IG35:                ;; offset=0x036C
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG36:                ;; offset=0x0373
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
G_M000_IG37:                ;; offset=0x0379
       mov      eax, r14d
       shl      rax, 32
       mov      ecx, r15d
       or       rax, rcx
       mov      rdx, r13
 
G_M000_IG38:                ;; offset=0x0389
       add      rsp, 120
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG39:                ;; offset=0x0398
       mov      rdi, 0x74AC53DC6E00
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       mov      rdi, 0x74A884000408
       mov      r12, gword ptr [rdi]
       jmp      G_M000_IG04
 
G_M000_IG40:                ;; offset=0x03BA
       mov      rdi, rbx
       mov      r11, 0x74AC526C00B8
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      r12, rax
       jmp      G_M000_IG04
 
G_M000_IG41:                ;; offset=0x03D2
       mov      rdi, r12
       mov      r11, 0x74AC526C00D0
       call     [r11]System.IDisposable:Dispose():this
       jmp      SHORT G_M000_IG37
 
G_M000_IG42:                ;; offset=0x03E4
       push     rax
 
G_M000_IG43:                ;; offset=0x03E5
       cmp      gword ptr [rbp-0xA0], 0
       je       SHORT G_M000_IG46
 
G_M000_IG44:                ;; offset=0x03EF
       mov      rdi, 0x74AC53D745D8
       mov      rax, gword ptr [rbp-0xA0]
       cmp      qword ptr [rax], rdi
       je       SHORT G_M000_IG46
 
G_M000_IG45:                ;; offset=0x0405
       mov      rdi, rax
       mov      r11, 0x74AC526C00D0
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG46:                ;; offset=0x0415
       nop      
 
G_M000_IG47:                ;; offset=0x0416
       add      rsp, 8
       ret      
 
; Total bytes of code 1051

