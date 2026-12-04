; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 432
       lea      rbp, [rsp+0x1B0]
       xor      eax, eax
       mov      qword ptr [rbp-0x198], rax
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x190], xmm8
       mov      rax, -336
 
G_M000_IG16:                ;; offset=0x0030
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT G_M000_IG16
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x004C
       mov      dword ptr [rbp-0x18C], 0x3E8
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x198], rax
       mov      rdi, gword ptr [rbp-0x198]
       lea      rsi, [rbp-0x78]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       nop      
 
G_M000_IG03:                ;; offset=0x0086
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x008B
       mov      rdi, 0x76412A8374F0
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x76412A8372E8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x80], rax
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       mov      rdi, gword ptr [rbp-0x80]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_UnitPrice():System.Decimal:this]
       mov      qword ptr [rbp-0x90], rax
       mov      qword ptr [rbp-0x88], rdx
       mov      rdi, gword ptr [rbp-0x80]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_Quantity():int:this]
       mov      edi, eax
       call     [System.Decimal:op_Implicit(int):System.Decimal]
       mov      qword ptr [rbp-0xB0], rax
       mov      qword ptr [rbp-0xA8], rdx
       mov      rdx, qword ptr [rbp-0xB0]
       mov      rcx, qword ptr [rbp-0xA8]
       mov      rdi, qword ptr [rbp-0x90]
       mov      rsi, qword ptr [rbp-0x88]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xC0], rax
       mov      qword ptr [rbp-0xB8], rdx
       mov      rdx, qword ptr [rbp-0xC0]
       mov      rcx, qword ptr [rbp-0xB8]
       mov      rdi, qword ptr [rbp-0xA0]
       mov      rsi, qword ptr [rbp-0x98]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD0], rax
       mov      qword ptr [rbp-0xC8], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x0168
       mov      eax, dword ptr [rbp-0x18C]
       dec      eax
       mov      dword ptr [rbp-0x18C], eax
       cmp      dword ptr [rbp-0x18C], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x017F
       lea      rdi, [rbp-0x18C]
       mov      esi, 62
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x0192
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x76412A8372E8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x01AE
       call     G_M000_IG13
       nop      
 
G_M000_IG09:                ;; offset=0x01B4
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0xE0], xmm0
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0xF0], xmm0
       lea      rdi, [rbp-0xE0]
       mov      esi, 100
       call     [System.Decimal:.ctor(int):this]
       mov      rdx, qword ptr [rbp-0xE0]
       mov      rcx, qword ptr [rbp-0xD8]
       mov      rdi, qword ptr [rbp-0xF0]
       mov      rsi, qword ptr [rbp-0xE8]
       call     [System.Decimal:op_GreaterThanOrEqual(System.Decimal,System.Decimal):bool]
       test     eax, eax
       jne      SHORT G_M000_IG10
       mov      rdi, 0x76412A5770E8
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x7641a4bc8710)]
       vmovups  xmmword ptr [rbp-0x140], xmm0
       jmp      G_M000_IG11
 
G_M000_IG10:                ;; offset=0x022A
       mov      rdi, 0x76412A8374F8
       call     CORINFO_HELP_COUNTPROFILE32
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x100], xmm0
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0x110], xmm0
       lea      rdi, [rbp-0x100]
       mov      esi, 5
       xor      edx, edx
       xor      ecx, ecx
       xor      r8d, r8d
       mov      r9d, 2
       call     [System.Decimal:.ctor(int,int,int,bool,byte):this]
       mov      rdx, qword ptr [rbp-0x100]
       mov      rcx, qword ptr [rbp-0xF8]
       mov      rdi, qword ptr [rbp-0x110]
       mov      rsi, qword ptr [rbp-0x108]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x120], rax
       mov      qword ptr [rbp-0x118], rdx
       mov      rdi, qword ptr [rbp-0x120]
       mov      rsi, qword ptr [rbp-0x118]
       mov      edx, 2
       call     [System.Math:Round(System.Decimal,int):System.Decimal]
       mov      qword ptr [rbp-0x130], rax
       mov      qword ptr [rbp-0x128], rdx
       vmovups  xmm0, xmmword ptr [rbp-0x130]
       vmovups  xmmword ptr [rbp-0x140], xmm0
 
G_M000_IG11:                ;; offset=0x02D8
       mov      rdi, 0x76412A8374FC
       call     CORINFO_HELP_COUNTPROFILE32
       vmovups  xmm0, xmmword ptr [rbp-0x140]
       vmovups  xmmword ptr [rbp-0x50], xmm0
       mov      rdx, qword ptr [rbp-0x50]
       mov      rcx, qword ptr [rbp-0x48]
       mov      rdi, qword ptr [rbp-0x40]
       mov      rsi, qword ptr [rbp-0x38]
       call     [System.Decimal:op_Subtraction(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x150], rax
       mov      qword ptr [rbp-0x148], rdx
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Region():System.String:this]
       mov      rdi, rax
       call     [OrderLife.Pricing:TaxRate(System.String):System.Decimal]
       mov      qword ptr [rbp-0x160], rax
       mov      qword ptr [rbp-0x158], rdx
       mov      rdx, qword ptr [rbp-0x160]
       mov      rcx, qword ptr [rbp-0x158]
       mov      rdi, qword ptr [rbp-0x150]
       mov      rsi, qword ptr [rbp-0x148]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x170], rax
       mov      qword ptr [rbp-0x168], rdx
       mov      rdi, qword ptr [rbp-0x170]
       mov      rsi, qword ptr [rbp-0x168]
       mov      edx, 2
       call     [System.Math:Round(System.Decimal,int):System.Decimal]
       mov      qword ptr [rbp-0x180], rax
       mov      qword ptr [rbp-0x178], rdx
       vmovups  xmm0, xmmword ptr [rbp-0x180]
       vmovups  xmmword ptr [rbp-0x60], xmm0
       mov      rdi, 0x76412A6DF520
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x188], rax
       vmovups  xmm0, xmmword ptr [rbp-0x60]
       vmovups  xmmword ptr [rsp], xmm0
       mov      rcx, qword ptr [rbp-0x50]
       mov      r8, qword ptr [rbp-0x48]
       mov      rsi, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
       mov      rdi, gword ptr [rbp-0x188]
       call     [OrderLife.PriceQuote:.ctor(System.Decimal,System.Decimal,System.Decimal):this]
       mov      rax, gword ptr [rbp-0x188]
 
G_M000_IG12:                ;; offset=0x03E3
       add      rsp, 432
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x03EC
       sub      rsp, 24
 
G_M000_IG14:                ;; offset=0x03F0
       mov      rdi, 0x76412A8374F4
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x76412A8372E8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x0414
       add      rsp, 24
       ret      
 
; Total bytes of code 1049

; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 432
       lea      rbp, [rsp+0x1B0]
       xor      eax, eax
       mov      qword ptr [rbp-0x198], rax
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x190], xmm8
       mov      rax, -336
 
G_M000_IG16:                ;; offset=0x0030
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT G_M000_IG16
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x004C
       mov      dword ptr [rbp-0x18C], 0x3E8
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x198], rax
       mov      rdi, gword ptr [rbp-0x198]
       lea      rsi, [rbp-0x78]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       nop      
 
G_M000_IG03:                ;; offset=0x0086
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x008B
       mov      rdi, 0x76412A8374F0
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x76412A8372E8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x80], rax
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       mov      rdi, gword ptr [rbp-0x80]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_UnitPrice():System.Decimal:this]
       mov      qword ptr [rbp-0x90], rax
       mov      qword ptr [rbp-0x88], rdx
       mov      rdi, gword ptr [rbp-0x80]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_Quantity():int:this]
       mov      edi, eax
       call     [System.Decimal:op_Implicit(int):System.Decimal]
       mov      qword ptr [rbp-0xB0], rax
       mov      qword ptr [rbp-0xA8], rdx
       mov      rdx, qword ptr [rbp-0xB0]
       mov      rcx, qword ptr [rbp-0xA8]
       mov      rdi, qword ptr [rbp-0x90]
       mov      rsi, qword ptr [rbp-0x88]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xC0], rax
       mov      qword ptr [rbp-0xB8], rdx
       mov      rdx, qword ptr [rbp-0xC0]
       mov      rcx, qword ptr [rbp-0xB8]
       mov      rdi, qword ptr [rbp-0xA0]
       mov      rsi, qword ptr [rbp-0x98]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD0], rax
       mov      qword ptr [rbp-0xC8], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x0168
       mov      eax, dword ptr [rbp-0x18C]
       dec      eax
       mov      dword ptr [rbp-0x18C], eax
       cmp      dword ptr [rbp-0x18C], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x017F
       lea      rdi, [rbp-0x18C]
       mov      esi, 62
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x0192
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x76412A8372E8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x01AE
       call     G_M000_IG13
       nop      
 
G_M000_IG09:                ;; offset=0x01B4
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0xE0], xmm0
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0xF0], xmm0
       lea      rdi, [rbp-0xE0]
       mov      esi, 100
       call     [System.Decimal:.ctor(int):this]
       mov      rdx, qword ptr [rbp-0xE0]
       mov      rcx, qword ptr [rbp-0xD8]
       mov      rdi, qword ptr [rbp-0xF0]
       mov      rsi, qword ptr [rbp-0xE8]
       call     [System.Decimal:op_GreaterThanOrEqual(System.Decimal,System.Decimal):bool]
       test     eax, eax
       jne      SHORT G_M000_IG10
       mov      rdi, 0x76412A5770E8
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x7641a4bc8710)]
       vmovups  xmmword ptr [rbp-0x140], xmm0
       jmp      G_M000_IG11
 
G_M000_IG10:                ;; offset=0x022A
       mov      rdi, 0x76412A8374F8
       call     CORINFO_HELP_COUNTPROFILE32
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x100], xmm0
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0x110], xmm0
       lea      rdi, [rbp-0x100]
       mov      esi, 5
       xor      edx, edx
       xor      ecx, ecx
       xor      r8d, r8d
       mov      r9d, 2
       call     [System.Decimal:.ctor(int,int,int,bool,byte):this]
       mov      rdx, qword ptr [rbp-0x100]
       mov      rcx, qword ptr [rbp-0xF8]
       mov      rdi, qword ptr [rbp-0x110]
       mov      rsi, qword ptr [rbp-0x108]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x120], rax
       mov      qword ptr [rbp-0x118], rdx
       mov      rdi, qword ptr [rbp-0x120]
       mov      rsi, qword ptr [rbp-0x118]
       mov      edx, 2
       call     [System.Math:Round(System.Decimal,int):System.Decimal]
       mov      qword ptr [rbp-0x130], rax
       mov      qword ptr [rbp-0x128], rdx
       vmovups  xmm0, xmmword ptr [rbp-0x130]
       vmovups  xmmword ptr [rbp-0x140], xmm0
 
G_M000_IG11:                ;; offset=0x02D8
       mov      rdi, 0x76412A8374FC
       call     CORINFO_HELP_COUNTPROFILE32
       vmovups  xmm0, xmmword ptr [rbp-0x140]
       vmovups  xmmword ptr [rbp-0x50], xmm0
       mov      rdx, qword ptr [rbp-0x50]
       mov      rcx, qword ptr [rbp-0x48]
       mov      rdi, qword ptr [rbp-0x40]
       mov      rsi, qword ptr [rbp-0x38]
       call     [System.Decimal:op_Subtraction(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x150], rax
       mov      qword ptr [rbp-0x148], rdx
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Region():System.String:this]
       mov      rdi, rax
       call     [OrderLife.Pricing:TaxRate(System.String):System.Decimal]
       mov      qword ptr [rbp-0x160], rax
       mov      qword ptr [rbp-0x158], rdx
       mov      rdx, qword ptr [rbp-0x160]
       mov      rcx, qword ptr [rbp-0x158]
       mov      rdi, qword ptr [rbp-0x150]
       mov      rsi, qword ptr [rbp-0x148]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x170], rax
       mov      qword ptr [rbp-0x168], rdx
       mov      rdi, qword ptr [rbp-0x170]
       mov      rsi, qword ptr [rbp-0x168]
       mov      edx, 2
       call     [System.Math:Round(System.Decimal,int):System.Decimal]
       mov      qword ptr [rbp-0x180], rax
       mov      qword ptr [rbp-0x178], rdx
       vmovups  xmm0, xmmword ptr [rbp-0x180]
       vmovups  xmmword ptr [rbp-0x60], xmm0
       mov      rdi, 0x76412A6DF520
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x188], rax
       vmovups  xmm0, xmmword ptr [rbp-0x60]
       vmovups  xmmword ptr [rsp], xmm0
       mov      rcx, qword ptr [rbp-0x50]
       mov      r8, qword ptr [rbp-0x48]
       mov      rsi, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
       mov      rdi, gword ptr [rbp-0x188]
       call     [OrderLife.PriceQuote:.ctor(System.Decimal,System.Decimal,System.Decimal):this]
       mov      rax, gword ptr [rbp-0x188]
 
G_M000_IG12:                ;; offset=0x03E3
       add      rsp, 432
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x03EC
       sub      rsp, 24
 
G_M000_IG14:                ;; offset=0x03F0
       mov      rdi, 0x76412A8374F4
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x76412A8372E8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x0414
       add      rsp, 24
       ret      
 
; Total bytes of code 1049

; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Tier1)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 1304832
; 13 inlinees with PGO data; 110 single block inlinees; 6 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 296
       lea      rbp, [rsp+0x150]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  xmmword ptr [rbp-0x78], xmm8
       xor      eax, eax
       mov      qword ptr [rbp-0x68], rax
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x002C
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      r12, gword ptr [rbx+0x10]
       mov      ecx, dword ptr [r12+0x14]
       mov      dword ptr [rbp-0x12C], ecx
       xor      eax, eax
 
G_M000_IG03:                ;; offset=0x0046
       cmp      eax, dword ptr [r12+0x10]
       jae      G_M000_IG09
 
G_M000_IG04:                ;; offset=0x0051
       mov      rdx, gword ptr [r12+0x08]
       cmp      eax, dword ptr [rdx+0x08]
       jae      G_M000_IG74
       mov      rdx, gword ptr [rdx+8*rax+0x10]
       inc      eax
       mov      qword ptr [rbp-0x150], rax
       mov      eax, dword ptr [rdx+0x18]
       mov      edi, dword ptr [rdx+0x1C]
       mov      rsi, qword ptr [rdx+0x20]
       mov      edx, dword ptr [rdx+0x10]
       test     edx, edx
       jl       G_M000_IG33
       xor      r9d, r9d
 
G_M000_IG05:                ;; offset=0x0085
       mov      r10d, edx
       mov      dword ptr [rbp-0x48], eax
       mov      dword ptr [rbp-0x44], edi
       mov      qword ptr [rbp-0x40], rsi
       mov      dword ptr [rbp-0x58], r9d
       xor      edx, edx
       mov      dword ptr [rbp-0x54], edx
       mov      qword ptr [rbp-0x50], r10
       add      eax, r9d
       shr      eax, 16
       movzx    rdx, al
       mov      eax, edi
       or       eax, dword ptr [rbp-0x3C]
       jne      G_M000_IG39
       cmp      dword ptr [rbp-0x4C], 0
       jne      G_M000_IG37
       mov      esi, dword ptr [rbp-0x40]
       imul     rsi, r10
       cmp      edx, 28
       jg       G_M000_IG34
 
G_M000_IG06:                ;; offset=0x00CD
       mov      qword ptr [rbp-0x40], rsi
 
G_M000_IG07:                ;; offset=0x00D1
       mov      edi, dword ptr [rbp-0x58]
       xor      edi, dword ptr [rbp-0x48]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x48], edi
 
G_M000_IG08:                ;; offset=0x00E7
       mov      dword ptr [rbp-0x88], r15d
       mov      dword ptr [rbp-0x84], r14d
       mov      qword ptr [rbp-0x80], r13
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0x98], xmm0
       lea      rdi, [rbp-0x88]
       lea      rsi, [rbp-0x98]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0x88]
       mov      r14d, dword ptr [rbp-0x84]
       mov      r13, qword ptr [rbp-0x80]
       mov      ecx, dword ptr [rbp-0x12C]
       cmp      ecx, dword ptr [r12+0x14]
       mov      rax, qword ptr [rbp-0x150]
       je       G_M000_IG03
       jmp      G_M000_IG53
 
G_M000_IG09:                ;; offset=0x014B
       mov      eax, r14d
       or       rax, r13
       je       G_M000_IG58
       mov      edi, r15d
       sar      edi, 31
       jne      G_M000_IG54
       mov      esi, 1
       mov      edi, r15d
       neg      edi
       mov      rcx, r13
       mov      r8d, r14d
       mov      r9d, 100
       xor      r10d, r10d
       test     edi, edi
       je       SHORT G_M000_IG14
 
G_M000_IG10:                ;; offset=0x0180
       sar      edi, 16
       jns      SHORT G_M000_IG12
 
G_M000_IG11:                ;; offset=0x0185
       neg      edi
       mov      esi, -1
       mov      ecx, 100
       mov      r9, r13
       xor      r8d, r8d
       mov      r10d, r14d
 
G_M000_IG12:                ;; offset=0x019A
       cmp      edi, 9
       jae      G_M000_IG55
       mov      eax, edi
       mov      rdx, 0x76412940FE88
       mov      r11d, dword ptr [rdx+4*rax]
 
G_M000_IG13:                ;; offset=0x01B3
       mov      eax, r11d
       mul      rdx:rax, rcx
       mov      rcx, rax
       mov      r8d, r8d
       mov      eax, r11d
       imul     r8, rax
       add      r8, rdx
       mov      rax, r8
       shr      rax, 32
       jne      SHORT G_M000_IG17
       add      edi, -9
       test     edi, edi
       jg       SHORT G_M000_IG12
 
G_M000_IG14:                ;; offset=0x01D9
       mov      edi, r8d
       sub      edi, r10d
       jne      G_M000_IG56
       mov      rdi, rcx
       sub      rdi, r9
       je       G_M000_IG57
 
G_M000_IG15:                ;; offset=0x01F1
       cmp      rdi, rcx
       jbe      SHORT G_M000_IG17
 
G_M000_IG16:                ;; offset=0x01F6
       neg      esi
 
G_M000_IG17:                ;; offset=0x01F8
       test     esi, esi
       jl       G_M000_IG58
 
G_M000_IG18:                ;; offset=0x0200
       mov      dword ptr [rbp-0xA8], r15d
       mov      dword ptr [rbp-0xA4], r14d
       mov      qword ptr [rbp-0xA0], r13
       mov      dword ptr [rbp-0xB8], 0x20000
       xor      edi, edi
       mov      dword ptr [rbp-0xB4], edi
       mov      qword ptr [rbp-0xB0], 5
       lea      rdi, [rbp-0xA8]
       lea      rsi, [rbp-0xB8]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0xA8]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      edx, dword ptr [rbp-0xC8]
       sar      edx, 16
       movzx    rax, dl
       add      eax, -2
       test     eax, eax
       jle      G_M000_IG24
 
G_M000_IG19:                ;; offset=0x026D
       mov      edx, dword ptr [rbp-0xC8]
       mov      edi, eax
       shl      edi, 16
       sub      edx, edi
       mov      dword ptr [rbp-0xC8], edx
       xor      edi, edi
       cmp      eax, 9
       jae      G_M000_IG61
 
G_M000_IG20:                ;; offset=0x028B
       mov      esi, eax
       mov      rax, 0x76412940FE88
       mov      esi, dword ptr [rax+4*rsi]
       cmp      dword ptr [rbp-0xC4], 0
       jne      G_M000_IG65
       mov      rcx, qword ptr [rbp-0xC0]
       cmp      qword ptr [rbp-0xC0], 0
       je       SHORT G_M000_IG24
 
G_M000_IG21:                ;; offset=0x02B8
       mov      rax, qword ptr [rbp-0xC0]
       mov      r8d, esi
       xor      edx, edx
       div      rdx:rax, r8
       mov      qword ptr [rbp-0xC0], rax
       imul     eax, esi
       sub      ecx, eax
 
G_M000_IG22:                ;; offset=0x02D3
       add      ecx, ecx
       mov      eax, dword ptr [rbp-0xC0]
       and      eax, 1
       lea      edx, [rcx+0x01]
       or       eax, edi
       cmovne   ecx, edx
       cmp      esi, ecx
       jae      SHORT G_M000_IG24
 
G_M000_IG23:                ;; offset=0x02EA
       mov      rdi, qword ptr [rbp-0xC0]
       inc      rdi
       mov      qword ptr [rbp-0xC0], rdi
       mov      eax, dword ptr [rbp-0xC4]
       inc      eax
       test     rdi, rdi
       cmovne   eax, dword ptr [rbp-0xC4]
       mov      dword ptr [rbp-0xC4], eax
 
G_M000_IG24:                ;; offset=0x0313
       mov      r12d, dword ptr [rbp-0xC8]
       mov      eax, dword ptr [rbp-0xC4]
       mov      rcx, qword ptr [rbp-0xC0]
 
G_M000_IG25:                ;; offset=0x0327
       mov      dword ptr [rbp-0x11C], eax
       mov      qword ptr [rbp-0x128], rcx
       mov      dword ptr [rbp-0xD8], r15d
       mov      dword ptr [rbp-0xD4], r14d
       mov      qword ptr [rbp-0xD0], r13
       mov      dword ptr [rbp-0xE8], r12d
       mov      dword ptr [rbp-0xE4], eax
       mov      qword ptr [rbp-0xE0], rcx
       lea      rdi, [rbp-0xD8]
       lea      rsi, [rbp-0xE8]
       mov      edx, 1
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      eax, dword ptr [rbp-0xD8]
       mov      dword ptr [rbp-0x130], eax
       mov      ecx, dword ptr [rbp-0xD4]
       mov      dword ptr [rbp-0x134], ecx
       mov      rdx, qword ptr [rbp-0xD0]
       mov      qword ptr [rbp-0x140], rdx
       mov      rdi, gword ptr [rbx+0x08]
       call     [OrderLife.Pricing:TaxRate(System.String):System.Decimal]
       mov      qword ptr [rbp-0x38], rax
       mov      qword ptr [rbp-0x30], rdx
       mov      ebx, dword ptr [rbp-0x130]
       mov      dword ptr [rbp-0xF8], ebx
       mov      ebx, dword ptr [rbp-0x134]
       mov      dword ptr [rbp-0xF4], ebx
       mov      rbx, qword ptr [rbp-0x140]
       mov      qword ptr [rbp-0xF0], rbx
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0x108], xmm0
       lea      rdi, [rbp-0xF8]
       lea      rsi, [rbp-0x108]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0xF8]
       vmovups  xmmword ptr [rbp-0x118], xmm0
       mov      edx, dword ptr [rbp-0x118]
       sar      edx, 16
       movzx    rax, dl
       add      eax, -2
       test     eax, eax
       jle      G_M000_IG31
 
G_M000_IG26:                ;; offset=0x041C
       mov      edx, dword ptr [rbp-0x118]
       mov      edi, eax
       shl      edi, 16
       sub      edx, edi
       mov      dword ptr [rbp-0x118], edx
       xor      edi, edi
       cmp      eax, 9
       jae      G_M000_IG67
 
G_M000_IG27:                ;; offset=0x043A
       mov      esi, eax
       mov      rax, 0x76412940FE88
       mov      esi, dword ptr [rax+4*rsi]
       cmp      dword ptr [rbp-0x114], 0
       jne      G_M000_IG72
       mov      rcx, qword ptr [rbp-0x110]
       cmp      qword ptr [rbp-0x110], 0
       je       SHORT G_M000_IG31
 
G_M000_IG28:                ;; offset=0x0467
       mov      rax, qword ptr [rbp-0x110]
       mov      r8d, esi
       xor      edx, edx
       div      rdx:rax, r8
       mov      qword ptr [rbp-0x110], rax
       imul     eax, esi
       sub      ecx, eax
 
G_M000_IG29:                ;; offset=0x0482
       add      ecx, ecx
       mov      eax, dword ptr [rbp-0x110]
       and      eax, 1
       lea      edx, [rcx+0x01]
       or       eax, edi
       cmovne   ecx, edx
       cmp      esi, ecx
       jae      SHORT G_M000_IG31
 
G_M000_IG30:                ;; offset=0x0499
       mov      rdi, qword ptr [rbp-0x110]
       inc      rdi
       mov      qword ptr [rbp-0x110], rdi
       mov      eax, dword ptr [rbp-0x114]
       inc      eax
       test     rdi, rdi
       cmovne   eax, dword ptr [rbp-0x114]
       mov      dword ptr [rbp-0x114], eax
 
G_M000_IG31:                ;; offset=0x04C2
       mov      rdi, 0x76412A6DF520
       call     CORINFO_HELP_NEWSFAST
       mov      dword ptr [rax+0x08], r15d
       mov      dword ptr [rax+0x0C], r14d
       mov      qword ptr [rax+0x10], r13
       mov      dword ptr [rax+0x18], r12d
       mov      ebx, dword ptr [rbp-0x11C]
       mov      dword ptr [rax+0x1C], ebx
       mov      rbx, qword ptr [rbp-0x128]
       mov      qword ptr [rax+0x20], rbx
       vmovups  xmm0, xmmword ptr [rbp-0x118]
       vmovups  xmmword ptr [rax+0x28], xmm0
 
G_M000_IG32:                ;; offset=0x0502
       add      rsp, 296
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG33:                ;; offset=0x0514
       mov      r9d, 0xFFFFFFFF80000000
       neg      edx
       jmp      G_M000_IG05
 
G_M000_IG34:                ;; offset=0x0521
       cmp      edx, 47
       jg       G_M000_IG52
       add      edx, -29
       mov      eax, edx
       mov      rdx, 0x764129415AF8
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
       jb       SHORT G_M000_IG36
       ja       SHORT G_M000_IG35
       test     al, 1
       je       SHORT G_M000_IG36
 
G_M000_IG35:                ;; offset=0x0560
       lea      rdx, [rax+0x01]
 
G_M000_IG36:                ;; offset=0x0564
       mov      dword ptr [rbp-0x5C], 28
       mov      rsi, rdx
       mov      edx, dword ptr [rbp-0x5C]
       jmp      G_M000_IG06
 
G_M000_IG37:                ;; offset=0x0576
       mov      dword ptr [rbp-0x5C], edx
       mov      eax, dword ptr [rbp-0x40]
       mul      rdx:rax, r10
       mov      qword ptr [rbp-0x78], rax
 
G_M000_IG38:                ;; offset=0x0583
       mov      dword ptr [rbp-0x70], edx
       mov      esi, 2
       jmp      G_M000_IG47
 
G_M000_IG39:                ;; offset=0x0590
       cmp      dword ptr [rbp-0x4C], 0
       jne      SHORT G_M000_IG42
       mov      dword ptr [rbp-0x5C], edx
       mov      eax, r10d
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      qword ptr [rbp-0x78], rax
       test     edi, edi
       je       SHORT G_M000_IG41
       mov      esi, r10d
       mov      r10d, edi
       imul     rsi, r10
       add      rsi, rdx
       mov      rax, rsi
       shr      rax, 32
       je       SHORT G_M000_IG40
       mov      qword ptr [rbp-0x70], rsi
       mov      esi, 3
       jmp      G_M000_IG48
 
G_M000_IG40:                ;; offset=0x05CE
       mov      rdx, rsi
       jmp      SHORT G_M000_IG38
 
G_M000_IG41:                ;; offset=0x05D3
       mov      rdx, rsi
       jmp      SHORT G_M000_IG38
 
G_M000_IG42:                ;; offset=0x05D8
       mov      dword ptr [rbp-0x5C], edx
       mov      rax, r10
       mul      rdx:rax, rsi
       mov      qword ptr [rbp-0x148], rdx
       mov      qword ptr [rbp-0x78], rax
       test     edi, edi
       je       SHORT G_M000_IG45
       xor      eax, eax
       mul      rdx:rax, rsi
       mov      rsi, rdx
       mov      r9, qword ptr [rbp-0x148]
       add      r9, rax
       cmp      r9, rax
       jae      SHORT G_M000_IG43
       lea      rsi, [rdx+0x01]
 
G_M000_IG43:                ;; offset=0x060B
       mov      eax, edi
       mul      rdx:rax, r10
       add      rsi, rdx
       add      r9, rax
       cmp      r9, rax
       jae      SHORT G_M000_IG44
       inc      rsi
 
G_M000_IG44:                ;; offset=0x061E
       mov      qword ptr [rbp-0x70], r9
       mov      qword ptr [rbp-0x68], rsi
       mov      esi, 5
       jmp      SHORT G_M000_IG47
 
G_M000_IG45:                ;; offset=0x062D
       mov      rdx, qword ptr [rbp-0x148]
       mov      qword ptr [rbp-0x70], rdx
       mov      esi, 3
       jmp      SHORT G_M000_IG47
 
G_M000_IG46:                ;; offset=0x063F
       test     esi, esi
       je       SHORT G_M000_IG52
       dec      esi
 
G_M000_IG47:                ;; offset=0x0645
       lea      rdi, [rbp-0x78]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG46
 
G_M000_IG48:                ;; offset=0x0651
       cmp      esi, 2
       ja       SHORT G_M000_IG51
       mov      edx, dword ptr [rbp-0x5C]
       cmp      edx, 28
       jle      SHORT G_M000_IG50
 
G_M000_IG49:                ;; offset=0x065E
       lea      rdi, [rbp-0x78]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG50:                ;; offset=0x066A
       mov      rdi, qword ptr [rbp-0x78]
       mov      qword ptr [rbp-0x40], rdi
       mov      edi, dword ptr [rbp-0x70]
       mov      dword ptr [rbp-0x44], edi
       jmp      G_M000_IG07
 
G_M000_IG51:                ;; offset=0x067D
       mov      edx, dword ptr [rbp-0x5C]
       jmp      SHORT G_M000_IG49
 
G_M000_IG52:                ;; offset=0x0682
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x48], xmm0
       jmp      G_M000_IG08
 
G_M000_IG53:                ;; offset=0x0690
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG54:                ;; offset=0x0697
       mov      esi, edi
       jmp      G_M000_IG17
 
G_M000_IG55:                ;; offset=0x069E
       mov      r11d, 0x3B9ACA00
       jmp      G_M000_IG13
 
G_M000_IG56:                ;; offset=0x06A9
       cmp      edi, r8d
       jbe      G_M000_IG17
       jmp      G_M000_IG16
 
G_M000_IG57:                ;; offset=0x06B7
       xor      esi, esi
       jmp      G_M000_IG17
 
G_M000_IG58:                ;; offset=0x06BE
       test     byte  ptr [(reloc 0x76412a577408)], 1
       jne      SHORT G_M000_IG60
 
G_M000_IG59:                ;; offset=0x06C7
       mov      rdi, 0x76412A5770E8
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
 
G_M000_IG60:                ;; offset=0x06D7
       mov      rdi, 0x7641A4BC8710
       mov      r12d, dword ptr [rdi]
       mov      eax, dword ptr [rdi+0x04]
       mov      rcx, qword ptr [rdi+0x08]
       jmp      G_M000_IG25
 
G_M000_IG61:                ;; offset=0x06F0
       add      eax, -9
       cmp      dword ptr [rbp-0xC4], 0
       jne      SHORT G_M000_IG62
       mov      rcx, qword ptr [rbp-0xC0]
       mov      rdx, qword ptr [rbp-0xC0]
       mov      rsi, 0x44B82FA09B5A53
       shr      rdx, 9
       mulx     rdx, rdx, rsi
       shr      rdx, 11
       mov      qword ptr [rbp-0xC0], rdx
       imul     edx, edx, 0x3B9ACA00
       sub      ecx, edx
       jmp      G_M000_IG64
 
G_M000_IG62:                ;; offset=0x0735
       mov      ecx, dword ptr [rbp-0xC4]
       shr      ecx, 9
       imul     rdx, rcx, 0x44B83
       shr      rdx, 39
       mov      ecx, dword ptr [rbp-0xC4]
       imul     esi, edx, 0x3B9ACA00
       sub      ecx, esi
       mov      dword ptr [rbp-0xC4], edx
       mov      esi, ecx
       mov      r8d, dword ptr [rbp-0xBC]
       mov      edx, r8d
       or       edx, esi
       je       SHORT G_M000_IG63
       mov      edx, ecx
       shl      rdx, 32
       mov      esi, r8d
       or       rdx, rsi
       mov      rcx, 0x44B82FA09B5A53
       shr      rdx, 9
       mulx     rdx, rdx, rcx
       shr      rdx, 11
       mov      dword ptr [rbp-0xBC], edx
       imul     edx, edx, 0x3B9ACA00
       mov      esi, r8d
       sub      esi, edx
 
G_M000_IG63:                ;; offset=0x07A1
       mov      r8d, dword ptr [rbp-0xC0]
       mov      edx, r8d
       or       edx, esi
       je       G_M000_IG68
       mov      edx, esi
       shl      rdx, 32
       mov      esi, r8d
       or       rdx, rsi
       mov      rcx, 0x44B82FA09B5A53
       shr      rdx, 9
       mulx     rdx, rdx, rcx
       shr      rdx, 11
       mov      dword ptr [rbp-0xC0], edx
       imul     edx, edx, 0x3B9ACA00
       mov      esi, r8d
       sub      esi, edx
       mov      ecx, esi
 
G_M000_IG64:                ;; offset=0x07E9
       mov      esi, 0x3B9ACA00
       test     eax, eax
       je       G_M000_IG22
       or       edi, ecx
       cmp      eax, 9
       jae      G_M000_IG61
       jmp      G_M000_IG20
 
G_M000_IG65:                ;; offset=0x0806
       mov      eax, dword ptr [rbp-0xC4]
       xor      edx, edx
       div      edx:eax, esi
       mov      ecx, eax
       imul     ecx, esi
       mov      edx, dword ptr [rbp-0xC4]
       sub      edx, ecx
       mov      dword ptr [rbp-0xC4], eax
       mov      ecx, edx
       mov      r8d, dword ptr [rbp-0xBC]
       mov      eax, r8d
       or       eax, ecx
       je       SHORT G_M000_IG66
       mov      eax, edx
       shl      rax, 32
       mov      edx, r8d
       or       rax, rdx
       mov      ecx, esi
       xor      edx, edx
       div      rdx:rax, rcx
       mov      dword ptr [rbp-0xBC], eax
       imul     eax, esi
       mov      ecx, r8d
       sub      ecx, eax
 
G_M000_IG66:                ;; offset=0x0854
       mov      r8d, dword ptr [rbp-0xC0]
       mov      eax, r8d
       or       eax, ecx
       je       G_M000_IG22
       mov      eax, ecx
       shl      rax, 32
       mov      edx, r8d
       or       rax, rdx
       mov      ecx, esi
       xor      edx, edx
       div      rdx:rax, rcx
       mov      dword ptr [rbp-0xC0], eax
       imul     eax, esi
       mov      ecx, r8d
       sub      ecx, eax
       jmp      G_M000_IG22
 
G_M000_IG67:                ;; offset=0x088C
       add      eax, -9
       cmp      dword ptr [rbp-0x114], 0
       jne      SHORT G_M000_IG69
       mov      rcx, qword ptr [rbp-0x110]
       mov      rdx, qword ptr [rbp-0x110]
       mov      rsi, 0x44B82FA09B5A53
       shr      rdx, 9
       mulx     rdx, rdx, rsi
       shr      rdx, 11
       mov      qword ptr [rbp-0x110], rdx
       imul     edx, edx, 0x3B9ACA00
       sub      ecx, edx
       jmp      G_M000_IG71
 
G_M000_IG68:                ;; offset=0x08D1
       mov      ecx, esi
       jmp      G_M000_IG64
 
G_M000_IG69:                ;; offset=0x08D8
       mov      ecx, dword ptr [rbp-0x114]
       shr      ecx, 9
       imul     rdx, rcx, 0x44B83
       shr      rdx, 39
       mov      ecx, dword ptr [rbp-0x114]
       imul     esi, edx, 0x3B9ACA00
       sub      ecx, esi
       mov      dword ptr [rbp-0x114], edx
       mov      esi, ecx
       mov      r8d, dword ptr [rbp-0x10C]
       mov      edx, r8d
       or       edx, esi
       je       SHORT G_M000_IG70
       mov      edx, ecx
       shl      rdx, 32
       mov      esi, r8d
       or       rdx, rsi
       mov      rcx, 0x44B82FA09B5A53
       shr      rdx, 9
       mulx     rdx, rdx, rcx
       shr      rdx, 11
       mov      dword ptr [rbp-0x10C], edx
       imul     edx, edx, 0x3B9ACA00
       mov      esi, r8d
       sub      esi, edx
 
G_M000_IG70:                ;; offset=0x0944
       mov      r8d, dword ptr [rbp-0x110]
       mov      edx, r8d
       or       edx, esi
       je       G_M000_IG75
       mov      edx, esi
       shl      rdx, 32
       mov      esi, r8d
       or       rdx, rsi
       mov      rcx, 0x44B82FA09B5A53
       shr      rdx, 9
       mulx     rdx, rdx, rcx
       shr      rdx, 11
       mov      dword ptr [rbp-0x110], edx
       imul     edx, edx, 0x3B9ACA00
       mov      esi, r8d
       sub      esi, edx
       mov      ecx, esi
 
G_M000_IG71:                ;; offset=0x098C
       mov      esi, 0x3B9ACA00
       test     eax, eax
       je       G_M000_IG29
       or       edi, ecx
       cmp      eax, 9
       jae      G_M000_IG67
       jmp      G_M000_IG27
 
G_M000_IG72:                ;; offset=0x09A9
       mov      eax, dword ptr [rbp-0x114]
       xor      edx, edx
       div      edx:eax, esi
       mov      ecx, eax
       imul     ecx, esi
       mov      edx, dword ptr [rbp-0x114]
       sub      edx, ecx
       mov      dword ptr [rbp-0x114], eax
       mov      ecx, edx
       mov      r8d, dword ptr [rbp-0x10C]
       mov      eax, r8d
       or       eax, ecx
       je       SHORT G_M000_IG73
       mov      eax, edx
       shl      rax, 32
       mov      edx, r8d
       or       rax, rdx
       mov      ecx, esi
       xor      edx, edx
       div      rdx:rax, rcx
       mov      dword ptr [rbp-0x10C], eax
       imul     eax, esi
       mov      ecx, r8d
       sub      ecx, eax
 
G_M000_IG73:                ;; offset=0x09F7
       mov      r8d, dword ptr [rbp-0x110]
       mov      eax, r8d
       or       eax, ecx
       je       G_M000_IG29
       mov      eax, ecx
       shl      rax, 32
       mov      edx, r8d
       or       rax, rdx
       mov      ecx, esi
       xor      edx, edx
       div      rdx:rax, rcx
       mov      dword ptr [rbp-0x110], eax
       imul     eax, esi
       mov      ecx, r8d
       sub      ecx, eax
       jmp      G_M000_IG29
 
G_M000_IG74:                ;; offset=0x0A2F
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
G_M000_IG75:                ;; offset=0x0A35
       mov      ecx, esi
       jmp      G_M000_IG71
 
; Total bytes of code 2620

