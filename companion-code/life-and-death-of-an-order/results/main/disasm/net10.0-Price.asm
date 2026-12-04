; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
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
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x004C
       mov      dword ptr [rbp-0x190], 0x3E8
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
       mov      rdi, 0x7BE4E42D8E48
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7BE4E42D8C50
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
       mov      eax, dword ptr [rbp-0x190]
       dec      eax
       mov      dword ptr [rbp-0x190], eax
       cmp      dword ptr [rbp-0x190], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x017F
       lea      rdi, [rbp-0x190]
       mov      esi, 62
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0190
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7BE4E42D8C50
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x01AC
       call     G_M000_IG13
       nop      
 
G_M000_IG09:                ;; offset=0x01B2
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
       mov      rdi, 0x7BE4E4054F68
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x7be55e30c5c8)]
       vmovups  xmmword ptr [rbp-0x140], xmm0
       jmp      G_M000_IG11
 
G_M000_IG10:                ;; offset=0x0228
       mov      rdi, 0x7BE4E42D8E50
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
 
G_M000_IG11:                ;; offset=0x02D6
       mov      rdi, 0x7BE4E42D8E54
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
       mov      rdi, 0x7BE4E42B4F10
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
 
G_M000_IG12:                ;; offset=0x03E1
       add      rsp, 432
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x03EA
       sub      rsp, 24
 
G_M000_IG14:                ;; offset=0x03EE
       mov      rdi, 0x7BE4E42D8E4C
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7BE4E42D8C50
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x0412
       add      rsp, 24
       ret      
 
; Total bytes of code 1047

; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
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
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x004C
       mov      dword ptr [rbp-0x190], 0x3E8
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
       mov      rdi, 0x7BE4E42D8E48
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7BE4E42D8C50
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
       mov      eax, dword ptr [rbp-0x190]
       dec      eax
       mov      dword ptr [rbp-0x190], eax
       cmp      dword ptr [rbp-0x190], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x017F
       lea      rdi, [rbp-0x190]
       mov      esi, 62
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0190
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7BE4E42D8C50
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x01AC
       call     G_M000_IG13
       nop      
 
G_M000_IG09:                ;; offset=0x01B2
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
       mov      rdi, 0x7BE4E4054F68
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x7be55e30c5c8)]
       vmovups  xmmword ptr [rbp-0x140], xmm0
       jmp      G_M000_IG11
 
G_M000_IG10:                ;; offset=0x0228
       mov      rdi, 0x7BE4E42D8E50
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
 
G_M000_IG11:                ;; offset=0x02D6
       mov      rdi, 0x7BE4E42D8E54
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
       mov      rdi, 0x7BE4E42B4F10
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
 
G_M000_IG12:                ;; offset=0x03E1
       add      rsp, 432
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x03EA
       sub      rsp, 24
 
G_M000_IG14:                ;; offset=0x03EE
       mov      rdi, 0x7BE4E42D8E4C
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7BE4E42D8C50
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x0412
       add      rsp, 24
       ret      
 
; Total bytes of code 1047

; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Tier1)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 877696
; 10 inlinees with PGO data; 93 single block inlinees; 5 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 376
       lea      rbp, [rsp+0x1A0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x002E
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      r12, gword ptr [rbx+0x10]
       mov      eax, dword ptr [r12+0x14]
       mov      dword ptr [rbp-0x174], eax
       xor      edx, edx
       jmp      G_M000_IG16
 
G_M000_IG03:                ;; offset=0x004D
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x48], xmm0
       jmp      G_M000_IG15
 
G_M000_IG04:                ;; offset=0x005B
       mov      esi, dword ptr [rbp-0x40]
       lea      rdi, [rbp-0x80]
       mov      rdx, r10
       mulx     rsi, r8, rsi
       mov      qword ptr [rdi], r8
       mov      rdi, qword ptr [rbp-0x80]
       mov      qword ptr [rbp-0x78], rdi
 
G_M000_IG05:                ;; offset=0x0075
       mov      dword ptr [rbp-0x70], esi
       mov      esi, 2
 
G_M000_IG06:                ;; offset=0x007D
       lea      rdi, [rbp-0x78]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       jne      SHORT G_M000_IG09
 
G_M000_IG07:                ;; offset=0x0089
       test     esi, esi
       je       SHORT G_M000_IG03
 
G_M000_IG08:                ;; offset=0x008D
       dec      esi
       lea      rdi, [rbp-0x78]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG07
 
G_M000_IG09:                ;; offset=0x009B
       cmp      esi, 2
       ja       SHORT G_M000_IG12
 
G_M000_IG10:                ;; offset=0x00A0
       mov      edx, dword ptr [rbp-0x5C]
       cmp      edx, 28
       jle      SHORT G_M000_IG13
 
G_M000_IG11:                ;; offset=0x00A8
       mov      dword ptr [rbp-0x5C], edx
 
G_M000_IG12:                ;; offset=0x00AB
       lea      rdi, [rbp-0x78]
       mov      edx, dword ptr [rbp-0x5C]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG13:                ;; offset=0x00BA
       mov      rax, qword ptr [rbp-0x78]
       mov      qword ptr [rbp-0x40], rax
       mov      eax, dword ptr [rbp-0x70]
       mov      dword ptr [rbp-0x44], eax
 
G_M000_IG14:                ;; offset=0x00C8
       mov      edi, dword ptr [rbp-0x58]
       xor      edi, dword ptr [rbp-0x48]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x48], edi
 
G_M000_IG15:                ;; offset=0x00DE
       mov      dword ptr [rbp-0xB0], r15d
       mov      dword ptr [rbp-0xAC], r14d
       mov      qword ptr [rbp-0xA8], r13
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC0], xmm0
       lea      rdi, [rbp-0xB0]
       lea      rsi, [rbp-0xC0]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0xB0]
       mov      r14d, dword ptr [rbp-0xAC]
       mov      r13, qword ptr [rbp-0xA8]
       mov      eax, dword ptr [rbp-0x174]
       mov      rdx, qword ptr [rbp-0x198]
 
G_M000_IG16:                ;; offset=0x0138
       cmp      eax, dword ptr [r12+0x14]
       jne      G_M000_IG57
       cmp      edx, dword ptr [r12+0x10]
       jae      G_M000_IG39
 
G_M000_IG17:                ;; offset=0x014E
       mov      rdi, gword ptr [r12+0x08]
       cmp      edx, dword ptr [rdi+0x08]
       jae      G_M000_IG61
       mov      rdi, gword ptr [rdi+8*rdx+0x10]
       inc      edx
       mov      qword ptr [rbp-0x198], rdx
       mov      edx, dword ptr [rdi+0x18]
       mov      esi, dword ptr [rdi+0x1C]
       mov      r8, qword ptr [rdi+0x20]
       mov      edi, dword ptr [rdi+0x10]
       test     edi, edi
       jl       G_M000_IG56
       xor      r9d, r9d
 
G_M000_IG18:                ;; offset=0x0182
       mov      r10d, edi
       mov      dword ptr [rbp-0x48], edx
       mov      dword ptr [rbp-0x44], esi
       mov      qword ptr [rbp-0x40], r8
       mov      dword ptr [rbp-0x58], r9d
       xor      edx, edx
       mov      dword ptr [rbp-0x54], edx
       mov      qword ptr [rbp-0x50], r10
       add      r9d, dword ptr [rbp-0x48]
       shr      r9d, 16
       movzx    rdx, r9b
       mov      dword ptr [rbp-0x5C], edx
       mov      edi, dword ptr [rbp-0x44]
       or       edi, dword ptr [rbp-0x3C]
       je       G_M000_IG30
 
G_M000_IG19:                ;; offset=0x01B7
       cmp      dword ptr [rbp-0x4C], 0
       je       G_M000_IG27
 
G_M000_IG20:                ;; offset=0x01C1
       mov      rdx, qword ptr [rbp-0x40]
       lea      rdi, [rbp-0x90]
       mulx     r8, rsi, r10
       mov      qword ptr [rdi], rsi
       mov      rdi, qword ptr [rbp-0x90]
       mov      qword ptr [rbp-0x78], rdi
       cmp      dword ptr [rbp-0x44], 0
       jne      SHORT G_M000_IG22
 
G_M000_IG21:                ;; offset=0x01E5
       mov      qword ptr [rbp-0x70], r8
       mov      esi, 3
       jmp      G_M000_IG06
 
G_M000_IG22:                ;; offset=0x01F3
       mov      rdx, qword ptr [rbp-0x40]
       xor      edi, edi
       lea      rsi, [rbp-0x98]
       mulx     rdx, r9, rdi
       mov      qword ptr [rsi], r9
       mov      rdi, qword ptr [rbp-0x98]
       mov      rsi, rdx
       add      r8, rdi
       cmp      r8, rdi
       jae      SHORT G_M000_IG24
 
G_M000_IG23:                ;; offset=0x021A
       lea      rsi, [rdx+0x01]
 
G_M000_IG24:                ;; offset=0x021E
       mov      edi, dword ptr [rbp-0x44]
       lea      r9, [rbp-0xA0]
       mov      rdx, r10
       mulx     r10, r11, rdi
       mov      qword ptr [r9], r11
       mov      rdi, qword ptr [rbp-0xA0]
       add      rsi, r10
       add      r8, rdi
       cmp      r8, rdi
       jae      SHORT G_M000_IG26
 
G_M000_IG25:                ;; offset=0x0245
       inc      rsi
 
G_M000_IG26:                ;; offset=0x0248
       mov      qword ptr [rbp-0x70], r8
       mov      qword ptr [rbp-0x68], rsi
       mov      esi, 5
       jmp      G_M000_IG06
 
G_M000_IG27:                ;; offset=0x025A
       mov      rdx, qword ptr [rbp-0x40]
       mov      edi, r10d
       lea      rsi, [rbp-0x88]
       mulx     rdi, r8, rdi
       mov      qword ptr [rsi], r8
       mov      rdx, qword ptr [rbp-0x88]
       mov      rsi, rdi
       mov      qword ptr [rbp-0x78], rdx
       cmp      dword ptr [rbp-0x44], 0
       je       G_M000_IG05
 
G_M000_IG28:                ;; offset=0x0288
       mov      esi, r10d
       mov      edx, dword ptr [rbp-0x44]
       imul     rsi, rdx
       add      rsi, rdi
       mov      rdx, rsi
       shr      rdx, 32
       je       G_M000_IG05
 
G_M000_IG29:                ;; offset=0x02A2
       mov      qword ptr [rbp-0x70], rsi
       mov      esi, 3
       jmp      G_M000_IG12
 
G_M000_IG30:                ;; offset=0x02B0
       cmp      dword ptr [rbp-0x4C], 0
       jne      G_M000_IG04
 
G_M000_IG31:                ;; offset=0x02BA
       mov      edi, dword ptr [rbp-0x40]
       mov      esi, r10d
       imul     rdi, rsi
       mov      edx, dword ptr [rbp-0x5C]
       cmp      edx, 28
       jle      SHORT G_M000_IG38
 
G_M000_IG32:                ;; offset=0x02CC
       cmp      edx, 47
       mov      dword ptr [rbp-0x5C], edx
       jg       G_M000_IG03
 
G_M000_IG33:                ;; offset=0x02D8
       mov      edx, dword ptr [rbp-0x5C]
       add      edx, -29
       mov      rsi, 0x7BE4E30693B0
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
       jb       SHORT G_M000_IG37
 
G_M000_IG34:                ;; offset=0x0309
       cmp      rdi, rsi
       ja       SHORT G_M000_IG36
 
G_M000_IG35:                ;; offset=0x030E
       test     al, 1
       je       SHORT G_M000_IG37
 
G_M000_IG36:                ;; offset=0x0312
       lea      rdx, [rax+0x01]
 
G_M000_IG37:                ;; offset=0x0316
       mov      edi, 28
       mov      rax, rdx
       mov      edx, edi
       mov      rdi, rax
 
G_M000_IG38:                ;; offset=0x0323
       mov      qword ptr [rbp-0x40], rdi
       jmp      G_M000_IG14
 
G_M000_IG39:                ;; offset=0x032C
       mov      dword ptr [rbp-0xD0], r15d
       mov      dword ptr [rbp-0xCC], r14d
       mov      qword ptr [rbp-0xC8], r13
       xor      edi, edi
       mov      dword ptr [rbp-0xE0], edi
 
G_M000_IG40:                ;; offset=0x0349
       mov      dword ptr [rbp-0xDC], edi
       mov      qword ptr [rbp-0xD8], 100
       mov      rdi, qword ptr [rbp-0xD8]
       mov      esi, dword ptr [rbp-0xDC]
       or       rdi, rsi
       je       SHORT G_M000_IG46
 
G_M000_IG41:                ;; offset=0x036C
       mov      rdi, qword ptr [rbp-0xC8]
       mov      esi, dword ptr [rbp-0xCC]
       or       rdi, rsi
       je       SHORT G_M000_IG45
 
G_M000_IG42:                ;; offset=0x037E
       mov      eax, dword ptr [rbp-0xD0]
       sar      eax, 31
       mov      edi, dword ptr [rbp-0xE0]
       sar      edi, 31
       sub      eax, edi
       jne      SHORT G_M000_IG44
 
G_M000_IG43:                ;; offset=0x0394
       lea      rdi, [rbp-0xD0]
       lea      rsi, [rbp-0xE0]
       call     [System.Decimal+DecCalc:VarDecCmpSub(byref,byref):int]
       jmp      SHORT G_M000_IG48
 
G_M000_IG44:                ;; offset=0x03AA
       jmp      SHORT G_M000_IG48
 
G_M000_IG45:                ;; offset=0x03AC
       mov      eax, dword ptr [rbp-0xE0]
       sar      eax, 31
       or       eax, 1
       neg      eax
       jmp      SHORT G_M000_IG48
 
G_M000_IG46:                ;; offset=0x03BC
       mov      rax, qword ptr [rbp-0xC8]
       mov      edi, dword ptr [rbp-0xCC]
       or       rdi, rax
       je       SHORT G_M000_IG49
 
G_M000_IG47:                ;; offset=0x03CE
       mov      eax, dword ptr [rbp-0xD0]
       sar      eax, 31
       or       eax, 1
 
G_M000_IG48:                ;; offset=0x03DA
       test     eax, eax
       jl       G_M000_IG58
 
G_M000_IG49:                ;; offset=0x03E2
       mov      dword ptr [rbp-0xF0], r15d
       mov      dword ptr [rbp-0xEC], r14d
       mov      qword ptr [rbp-0xE8], r13
       mov      dword ptr [rbp-0x100], 0x20000
       xor      edi, edi
       mov      dword ptr [rbp-0xFC], edi
       mov      qword ptr [rbp-0xF8], 5
       lea      rdi, [rbp-0xF0]
       lea      rsi, [rbp-0x100]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0xF0]
       vmovups  xmmword ptr [rbp-0x110], xmm0
       mov      edi, dword ptr [rbp-0x110]
       sar      edi, 16
       movzx    rsi, dil
       add      esi, -2
       test     esi, esi
       jle      SHORT G_M000_IG51
 
G_M000_IG50:                ;; offset=0x044C
       lea      rdi, [rbp-0x110]
       xor      edx, edx
       call     [System.Decimal+DecCalc:InternalRound(byref,uint,int)]
 
G_M000_IG51:                ;; offset=0x045B
       mov      r12d, dword ptr [rbp-0x110]
       mov      eax, dword ptr [rbp-0x10C]
       mov      rcx, qword ptr [rbp-0x108]
 
G_M000_IG52:                ;; offset=0x046F
       mov      dword ptr [rbp-0x120], r15d
       mov      dword ptr [rbp-0x11C], r14d
       mov      qword ptr [rbp-0x118], r13
       mov      dword ptr [rbp-0x130], r12d
       mov      dword ptr [rbp-0x178], eax
       mov      dword ptr [rbp-0x12C], eax
       mov      qword ptr [rbp-0x180], rcx
       mov      qword ptr [rbp-0x128], rcx
       lea      rdi, [rbp-0x120]
       lea      rsi, [rbp-0x130]
       mov      edx, 1
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      eax, dword ptr [rbp-0x120]
       mov      dword ptr [rbp-0x184], eax
       mov      ecx, dword ptr [rbp-0x11C]
       mov      dword ptr [rbp-0x188], ecx
       mov      rdx, qword ptr [rbp-0x118]
       mov      qword ptr [rbp-0x190], rdx
       mov      rdi, gword ptr [rbx+0x08]
       call     [OrderLife.Pricing:TaxRate(System.String):System.Decimal]
       mov      qword ptr [rbp-0x38], rax
       mov      qword ptr [rbp-0x30], rdx
       mov      ebx, dword ptr [rbp-0x184]
       mov      dword ptr [rbp-0x140], ebx
       mov      ebx, dword ptr [rbp-0x188]
       mov      dword ptr [rbp-0x13C], ebx
       mov      rbx, qword ptr [rbp-0x190]
       mov      qword ptr [rbp-0x138], rbx
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0x150], xmm0
       lea      rdi, [rbp-0x140]
       lea      rsi, [rbp-0x150]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0x140]
       vmovups  xmmword ptr [rbp-0x160], xmm0
       mov      edi, dword ptr [rbp-0x160]
       sar      edi, 16
       movzx    rsi, dil
       add      esi, -2
       test     esi, esi
       jle      SHORT G_M000_IG54
 
G_M000_IG53:                ;; offset=0x0561
       lea      rdi, [rbp-0x160]
       xor      edx, edx
       call     [System.Decimal+DecCalc:InternalRound(byref,uint,int)]
 
G_M000_IG54:                ;; offset=0x0570
       mov      ebx, dword ptr [rbp-0x160]
       mov      eax, dword ptr [rbp-0x15C]
       mov      dword ptr [rbp-0x164], eax
       mov      rcx, qword ptr [rbp-0x158]
       mov      qword ptr [rbp-0x170], rcx
       mov      rdi, 0x7BE4E42B4F10
       call     CORINFO_HELP_NEWSFAST
       mov      dword ptr [rax+0x08], r15d
       mov      dword ptr [rax+0x0C], r14d
       mov      qword ptr [rax+0x10], r13
       mov      dword ptr [rax+0x18], r12d
       mov      r15d, dword ptr [rbp-0x178]
       mov      dword ptr [rax+0x1C], r15d
       mov      r15, qword ptr [rbp-0x180]
       mov      qword ptr [rax+0x20], r15
       mov      dword ptr [rax+0x28], ebx
       mov      ebx, dword ptr [rbp-0x164]
       mov      dword ptr [rax+0x2C], ebx
       mov      rbx, qword ptr [rbp-0x170]
       mov      qword ptr [rax+0x30], rbx
 
G_M000_IG55:                ;; offset=0x05DC
       add      rsp, 376
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG56:                ;; offset=0x05EE
       mov      r9d, 0xFFFFFFFF80000000
       neg      edi
       jmp      G_M000_IG18
 
G_M000_IG57:                ;; offset=0x05FB
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG58:                ;; offset=0x0602
       test     byte  ptr [(reloc 0x7be4e4055288)], 1
       jne      SHORT G_M000_IG60
 
G_M000_IG59:                ;; offset=0x060B
       mov      rdi, 0x7BE4E4054F68
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
 
G_M000_IG60:                ;; offset=0x061B
       mov      rdi, 0x7BE55E30C5C8
       mov      r12d, dword ptr [rdi]
       mov      eax, dword ptr [rdi+0x04]
       mov      rcx, qword ptr [rdi+0x08]
       jmp      G_M000_IG52
 
G_M000_IG61:                ;; offset=0x0634
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 1594

