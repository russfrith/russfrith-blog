; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 432
       vzeroupper 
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
       mov      qword ptr [rbp-0x1A0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0056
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
       mov      dword ptr [rbp-0x190], 0x3E8
 
G_M000_IG03:                ;; offset=0x008F
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0094
       mov      rdi, 0x7D7B63941F40
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7D7B63941D70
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
       mov      rdi, qword ptr [rbp-0x90]
       mov      rsi, qword ptr [rbp-0x88]
       mov      rdx, qword ptr [rbp-0xB0]
       mov      rcx, qword ptr [rbp-0xA8]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xC0], rax
       mov      qword ptr [rbp-0xB8], rdx
       mov      rdi, qword ptr [rbp-0xA0]
       mov      rsi, qword ptr [rbp-0x98]
       mov      rdx, qword ptr [rbp-0xC0]
       mov      rcx, qword ptr [rbp-0xB8]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD0], rax
       mov      qword ptr [rbp-0xC8], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x0171
       mov      edi, dword ptr [rbp-0x190]
       dec      edi
       mov      dword ptr [rbp-0x190], edi
       cmp      dword ptr [rbp-0x190], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0188
       lea      rdi, [rbp-0x190]
       mov      esi, 62
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0199
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7D7B63941D70
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x01B5
       mov      rdi, rsp
       call     G_M000_IG14
 
G_M000_IG09:                ;; offset=0x01BD
       nop      
 
G_M000_IG10:                ;; offset=0x01BE
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0xE0], xmm0
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0xF0], xmm0
       lea      rdi, [rbp-0xE0]
       mov      esi, 100
       call     [System.Decimal:.ctor(int):this]
       mov      rdi, qword ptr [rbp-0xF0]
       mov      rsi, qword ptr [rbp-0xE8]
       mov      rdx, qword ptr [rbp-0xE0]
       mov      rcx, qword ptr [rbp-0xD8]
       call     [System.Decimal:op_GreaterThanOrEqual(System.Decimal,System.Decimal):bool]
       test     eax, eax
       jne      SHORT G_M000_IG11
       mov      rdi, 0x7D7B634C4D28
       mov      esi, 64
       call     CORINFO_HELP_GETSHARED_NONGCSTATIC_BASE
       vmovups  xmm0, xmmword ptr [(reloc 0x7d7bdda492b8)]
       vmovups  xmmword ptr [rbp-0x140], xmm0
       jmp      G_M000_IG12
 
G_M000_IG11:                ;; offset=0x0238
       mov      rdi, 0x7D7B63941F48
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
       call     [System.Decimal:.ctor(int,int,int,bool,ubyte):this]
       mov      rdi, qword ptr [rbp-0x110]
       mov      rsi, qword ptr [rbp-0x108]
       mov      rdx, qword ptr [rbp-0x100]
       mov      rcx, qword ptr [rbp-0xF8]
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
 
G_M000_IG12:                ;; offset=0x02E6
       mov      rdi, 0x7D7B63941F4C
       call     CORINFO_HELP_COUNTPROFILE32
       vmovups  xmm0, xmmword ptr [rbp-0x140]
       vmovups  xmmword ptr [rbp-0x50], xmm0
       mov      rdi, qword ptr [rbp-0x40]
       mov      rsi, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x50]
       mov      rcx, qword ptr [rbp-0x48]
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
       mov      rdi, qword ptr [rbp-0x150]
       mov      rsi, qword ptr [rbp-0x148]
       mov      rdx, qword ptr [rbp-0x160]
       mov      rcx, qword ptr [rbp-0x158]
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
       mov      rdi, 0x7D7B637CCD78
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x188], rax
       vmovups  xmm0, xmmword ptr [rbp-0x60]
       vmovups  xmmword ptr [rsp], xmm0
       mov      rsi, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
       mov      rcx, qword ptr [rbp-0x50]
       mov      r8, qword ptr [rbp-0x48]
       mov      rdi, gword ptr [rbp-0x188]
       call     [OrderLife.PriceQuote:.ctor(System.Decimal,System.Decimal,System.Decimal):this]
       mov      rax, gword ptr [rbp-0x188]
 
G_M000_IG13:                ;; offset=0x03F1
       add      rsp, 432
       pop      rbp
       ret      
 
G_M000_IG14:                ;; offset=0x03FA
       push     rbp
       sub      rsp, 32
       vzeroupper 
       mov      rbp, qword ptr [rdi+0x10]
       mov      qword ptr [rsp+0x10], rbp
       lea      rbp, [rbp+0x1B0]
 
G_M000_IG15:                ;; offset=0x0412
       mov      rdi, 0x7D7B63941F44
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7D7B63941D70
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG16:                ;; offset=0x0436
       add      rsp, 32
       pop      rbp
       ret      
 
; Total bytes of code 1084

; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 432
       vzeroupper 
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
       mov      qword ptr [rbp-0x1A0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0056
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
       mov      dword ptr [rbp-0x190], 0x3E8
 
G_M000_IG03:                ;; offset=0x008F
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0094
       mov      rdi, 0x7D7B63941F40
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7D7B63941D70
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
       mov      rdi, qword ptr [rbp-0x90]
       mov      rsi, qword ptr [rbp-0x88]
       mov      rdx, qword ptr [rbp-0xB0]
       mov      rcx, qword ptr [rbp-0xA8]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xC0], rax
       mov      qword ptr [rbp-0xB8], rdx
       mov      rdi, qword ptr [rbp-0xA0]
       mov      rsi, qword ptr [rbp-0x98]
       mov      rdx, qword ptr [rbp-0xC0]
       mov      rcx, qword ptr [rbp-0xB8]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD0], rax
       mov      qword ptr [rbp-0xC8], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x0171
       mov      edi, dword ptr [rbp-0x190]
       dec      edi
       mov      dword ptr [rbp-0x190], edi
       cmp      dword ptr [rbp-0x190], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0188
       lea      rdi, [rbp-0x190]
       mov      esi, 62
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0199
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7D7B63941D70
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x01B5
       mov      rdi, rsp
       call     G_M000_IG14
 
G_M000_IG09:                ;; offset=0x01BD
       nop      
 
G_M000_IG10:                ;; offset=0x01BE
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0xE0], xmm0
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0xF0], xmm0
       lea      rdi, [rbp-0xE0]
       mov      esi, 100
       call     [System.Decimal:.ctor(int):this]
       mov      rdi, qword ptr [rbp-0xF0]
       mov      rsi, qword ptr [rbp-0xE8]
       mov      rdx, qword ptr [rbp-0xE0]
       mov      rcx, qword ptr [rbp-0xD8]
       call     [System.Decimal:op_GreaterThanOrEqual(System.Decimal,System.Decimal):bool]
       test     eax, eax
       jne      SHORT G_M000_IG11
       mov      rdi, 0x7D7B634C4D28
       mov      esi, 64
       call     CORINFO_HELP_GETSHARED_NONGCSTATIC_BASE
       vmovups  xmm0, xmmword ptr [(reloc 0x7d7bdda492b8)]
       vmovups  xmmword ptr [rbp-0x140], xmm0
       jmp      G_M000_IG12
 
G_M000_IG11:                ;; offset=0x0238
       mov      rdi, 0x7D7B63941F48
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
       call     [System.Decimal:.ctor(int,int,int,bool,ubyte):this]
       mov      rdi, qword ptr [rbp-0x110]
       mov      rsi, qword ptr [rbp-0x108]
       mov      rdx, qword ptr [rbp-0x100]
       mov      rcx, qword ptr [rbp-0xF8]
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
 
G_M000_IG12:                ;; offset=0x02E6
       mov      rdi, 0x7D7B63941F4C
       call     CORINFO_HELP_COUNTPROFILE32
       vmovups  xmm0, xmmword ptr [rbp-0x140]
       vmovups  xmmword ptr [rbp-0x50], xmm0
       mov      rdi, qword ptr [rbp-0x40]
       mov      rsi, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x50]
       mov      rcx, qword ptr [rbp-0x48]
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
       mov      rdi, qword ptr [rbp-0x150]
       mov      rsi, qword ptr [rbp-0x148]
       mov      rdx, qword ptr [rbp-0x160]
       mov      rcx, qword ptr [rbp-0x158]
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
       mov      rdi, 0x7D7B637CCD78
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x188], rax
       vmovups  xmm0, xmmword ptr [rbp-0x60]
       vmovups  xmmword ptr [rsp], xmm0
       mov      rsi, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
       mov      rcx, qword ptr [rbp-0x50]
       mov      r8, qword ptr [rbp-0x48]
       mov      rdi, gword ptr [rbp-0x188]
       call     [OrderLife.PriceQuote:.ctor(System.Decimal,System.Decimal,System.Decimal):this]
       mov      rax, gword ptr [rbp-0x188]
 
G_M000_IG13:                ;; offset=0x03F1
       add      rsp, 432
       pop      rbp
       ret      
 
G_M000_IG14:                ;; offset=0x03FA
       push     rbp
       sub      rsp, 32
       vzeroupper 
       mov      rbp, qword ptr [rdi+0x10]
       mov      qword ptr [rsp+0x10], rbp
       lea      rbp, [rbp+0x1B0]
 
G_M000_IG15:                ;; offset=0x0412
       mov      rdi, 0x7D7B63941F44
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x7D7B63941D70
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG16:                ;; offset=0x0436
       add      rsp, 32
       pop      rbp
       ret      
 
; Total bytes of code 1084

; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 1094400
; 18 inlinees with PGO data; 43 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 280
       lea      rbp, [rsp+0x140]
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x001C
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      r12, gword ptr [rbx+0x10]
       mov      eax, dword ptr [r12+0x14]
       xor      edi, edi
       mov      dword ptr [rbp-0x130], eax
       jmp      G_M000_IG05
 
G_M000_IG03:                ;; offset=0x003B
       mov      ecx, dword ptr [rsi+0x18]
       mov      edx, dword ptr [rsi+0x1C]
       mov      r8, qword ptr [rsi+0x20]
       mov      r9d, dword ptr [rsi+0x10]
       test     r9d, r9d
       jl       G_M000_IG32
       xor      r10d, r10d
 
G_M000_IG04:                ;; offset=0x0055
       mov      esi, r9d
       mov      dword ptr [rbp-0x38], ecx
       mov      dword ptr [rbp-0x34], edx
       mov      qword ptr [rbp-0x30], r8
       mov      dword ptr [rbp-0x48], r10d
       xor      ecx, ecx
       mov      dword ptr [rbp-0x44], ecx
       mov      qword ptr [rbp-0x40], rsi
       lea      rdi, [rbp-0x38]
       lea      rsi, [rbp-0x48]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x38]
       mov      esi, dword ptr [rbp-0x34]
       mov      rdx, qword ptr [rbp-0x30]
       mov      dword ptr [rbp-0x58], r15d
       mov      dword ptr [rbp-0x54], r14d
       mov      qword ptr [rbp-0x50], r13
       mov      dword ptr [rbp-0x68], edi
       mov      dword ptr [rbp-0x64], esi
       mov      qword ptr [rbp-0x60], rdx
       lea      rdi, [rbp-0x58]
       lea      rsi, [rbp-0x68]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0x58]
       mov      r14d, dword ptr [rbp-0x54]
       mov      r13, qword ptr [rbp-0x50]
       mov      eax, dword ptr [rbp-0x130]
       mov      edi, dword ptr [rbp-0x12C]
 
G_M000_IG05:                ;; offset=0x00C5
       mov      rsi, r12
       cmp      eax, dword ptr [rsi+0x14]
       jne      G_M000_IG33
 
G_M000_IG06:                ;; offset=0x00D1
       mov      esi, dword ptr [r12+0x10]
       cmp      edi, esi
       jae      SHORT G_M000_IG08
 
G_M000_IG07:                ;; offset=0x00DA
       mov      rsi, gword ptr [r12+0x08]
       cmp      edi, dword ptr [rsi+0x08]
       jae      G_M000_IG35
       mov      ecx, edi
       mov      rsi, gword ptr [rsi+8*rcx+0x10]
       inc      edi
       mov      dword ptr [rbp-0x12C], edi
       jmp      G_M000_IG03
 
G_M000_IG08:                ;; offset=0x00FC
       mov      edi, r15d
       mov      esi, r14d
       mov      rax, r13
       mov      dword ptr [rbp-0x78], edi
       mov      dword ptr [rbp-0x74], esi
       mov      qword ptr [rbp-0x70], rax
       xor      edi, edi
       mov      dword ptr [rbp-0x88], edi
 
G_M000_IG09:                ;; offset=0x0117
       mov      dword ptr [rbp-0x84], edi
       mov      qword ptr [rbp-0x80], 100
       mov      rdi, qword ptr [rbp-0x80]
       mov      esi, dword ptr [rbp-0x84]
       or       rdi, rsi
       jne      SHORT G_M000_IG11
 
G_M000_IG10:                ;; offset=0x0134
       mov      rdi, qword ptr [rbp-0x70]
       mov      esi, dword ptr [rbp-0x74]
       or       rdi, rsi
       je       SHORT G_M000_IG15
       mov      eax, dword ptr [rbp-0x78]
       sar      eax, 31
       or       eax, 1
       jmp      SHORT G_M000_IG14
 
G_M000_IG11:                ;; offset=0x014B
       mov      rax, qword ptr [rbp-0x70]
       mov      edi, dword ptr [rbp-0x74]
       or       rdi, rax
       jne      SHORT G_M000_IG12
       mov      edi, dword ptr [rbp-0x88]
       sar      edi, 31
       or       edi, 1
       mov      eax, edi
       neg      eax
       jmp      SHORT G_M000_IG14
 
G_M000_IG12:                ;; offset=0x0169
       mov      eax, dword ptr [rbp-0x78]
       sar      eax, 31
       mov      edi, dword ptr [rbp-0x88]
       sar      edi, 31
       sub      eax, edi
       je       SHORT G_M000_IG13
       jmp      SHORT G_M000_IG14
 
G_M000_IG13:                ;; offset=0x017E
       lea      rdi, [rbp-0x78]
       lea      rsi, [rbp-0x88]
       call     [System.Decimal+DecCalc:VarDecCmpSub(byref,byref):int]
 
G_M000_IG14:                ;; offset=0x018F
       test     eax, eax
       jl       G_M000_IG22
 
G_M000_IG15:                ;; offset=0x0197
       mov      edi, r15d
       mov      esi, r14d
       mov      rax, r13
       mov      dword ptr [rbp-0x98], edi
       mov      dword ptr [rbp-0x94], esi
       mov      qword ptr [rbp-0x90], rax
       mov      dword ptr [rbp-0xA8], 0x20000
       xor      edi, edi
       mov      dword ptr [rbp-0xA4], edi
       mov      qword ptr [rbp-0xA0], 5
       lea      rdi, [rbp-0x98]
       lea      rsi, [rbp-0xA8]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0x98]
       vmovups  xmmword ptr [rbp-0xB8], xmm0
       mov      edi, dword ptr [rbp-0xB8]
       sar      edi, 16
       movzx    rsi, dil
       add      esi, -2
       test     esi, esi
       jle      SHORT G_M000_IG17
 
G_M000_IG16:                ;; offset=0x0208
       lea      rdi, [rbp-0xB8]
       xor      edx, edx
       call     [System.Decimal+DecCalc:InternalRound(byref,uint,int)]
 
G_M000_IG17:                ;; offset=0x0217
       mov      r12d, dword ptr [rbp-0xB8]
       mov      eax, dword ptr [rbp-0xB4]
       mov      rcx, qword ptr [rbp-0xB0]
 
G_M000_IG18:                ;; offset=0x022B
       mov      dword ptr [rbp-0x10C], eax
       mov      qword ptr [rbp-0x118], rcx
       mov      dword ptr [rbp-0xC8], r15d
       mov      dword ptr [rbp-0xC4], r14d
       mov      qword ptr [rbp-0xC0], r13
       mov      dword ptr [rbp-0xD8], r12d
       mov      dword ptr [rbp-0xD4], eax
       mov      qword ptr [rbp-0xD0], rcx
       lea      rdi, [rbp-0xC8]
       lea      rsi, [rbp-0xD8]
       mov      edx, 1
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      eax, dword ptr [rbp-0xC8]
       mov      dword ptr [rbp-0x134], eax
       mov      ecx, dword ptr [rbp-0xC4]
       mov      dword ptr [rbp-0x138], ecx
       mov      r8, qword ptr [rbp-0xC0]
       mov      qword ptr [rbp-0x140], r8
       mov      rdi, gword ptr [rbx+0x08]
       test     rdi, rdi
       je       SHORT G_M000_IG24
 
G_M000_IG19:                ;; offset=0x02A9
       cmp      dword ptr [rdi+0x08], 2
       jne      G_M000_IG27
 
G_M000_IG20:                ;; offset=0x02B3
       cmp      dword ptr [rdi+0x0C], 0x4A004E
       jne      G_M000_IG27
 
G_M000_IG21:                ;; offset=0x02C0
       mov      r9d, 0x50000
       mov      r10d, 0x19E1
       jmp      SHORT G_M000_IG25
 
G_M000_IG22:                ;; offset=0x02CE
       test     byte  ptr [(reloc 0x7d7b634c4d98)], 1
       je       G_M000_IG34
 
G_M000_IG23:                ;; offset=0x02DB
       mov      rdi, 0x7D7BDDA492B8
       mov      r12d, dword ptr [rdi]
       mov      eax, dword ptr [rdi+0x04]
       mov      rcx, qword ptr [rdi+0x08]
       jmp      G_M000_IG18
 
G_M000_IG24:                ;; offset=0x02F4
       mov      edi, 2
       mov      esi, 28
       mov      rdx, 0x7D7BDDA49258
       call     [System.ArgumentOutOfRangeException:ThrowIfGreaterThan[int](int,int,System.String)]
       mov      r9d, 0x20000
       mov      r10d, 5
 
G_M000_IG25:                ;; offset=0x031A
       mov      eax, dword ptr [rbp-0x134]
       mov      dword ptr [rbp-0xE8], eax
       mov      ecx, dword ptr [rbp-0x138]
       mov      dword ptr [rbp-0xE4], ecx
       mov      r8, qword ptr [rbp-0x140]
       mov      qword ptr [rbp-0xE0], r8
       mov      dword ptr [rbp-0xF8], r9d
       xor      edi, edi
       mov      dword ptr [rbp-0xF4], edi
       mov      qword ptr [rbp-0xF0], r10
       lea      rdi, [rbp-0xE8]
       lea      rsi, [rbp-0xF8]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0xE8]
       vmovups  xmmword ptr [rbp-0x108], xmm0
       mov      edi, dword ptr [rbp-0x108]
       sar      edi, 16
       movzx    rsi, dil
       add      esi, -2
       test     esi, esi
       jle      SHORT G_M000_IG30
 
G_M000_IG26:                ;; offset=0x038E
       lea      rdi, [rbp-0x108]
       xor      edx, edx
       call     [System.Decimal+DecCalc:InternalRound(byref,uint,int)]
       jmp      SHORT G_M000_IG30
 
G_M000_IG27:                ;; offset=0x039F
       cmp      dword ptr [rdi+0x08], 2
       jne      G_M000_IG24
 
G_M000_IG28:                ;; offset=0x03A9
       cmp      dword ptr [rdi+0x0C], 0x410043
       jne      G_M000_IG24
 
G_M000_IG29:                ;; offset=0x03B6
       mov      r9d, 0x40000
       mov      r10d, 725
       jmp      G_M000_IG25
 
G_M000_IG30:                ;; offset=0x03C7
       mov      ebx, dword ptr [rbp-0x108]
       mov      eax, dword ptr [rbp-0x104]
       mov      dword ptr [rbp-0x11C], eax
       mov      rcx, qword ptr [rbp-0x100]
       mov      qword ptr [rbp-0x128], rcx
       mov      rdi, 0x7D7B637CCD78
       call     CORINFO_HELP_NEWSFAST
       mov      dword ptr [rax+0x08], r15d
       mov      dword ptr [rax+0x0C], r14d
       mov      qword ptr [rax+0x10], r13
       mov      dword ptr [rax+0x18], r12d
       mov      r15d, dword ptr [rbp-0x10C]
       mov      dword ptr [rax+0x1C], r15d
       mov      r14, qword ptr [rbp-0x118]
       mov      qword ptr [rax+0x20], r14
       mov      dword ptr [rax+0x28], ebx
       mov      r13d, dword ptr [rbp-0x11C]
       mov      dword ptr [rax+0x2C], r13d
       mov      rbx, qword ptr [rbp-0x128]
       mov      qword ptr [rax+0x30], rbx
 
G_M000_IG31:                ;; offset=0x0435
       add      rsp, 280
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG32:                ;; offset=0x0447
       mov      r10d, 0xFFFFFFFF80000000
       neg      r9d
       jmp      G_M000_IG04
 
G_M000_IG33:                ;; offset=0x0455
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG34:                ;; offset=0x045C
       mov      rdi, 0x7D7B634C4D28
       mov      esi, 64
       call     CORINFO_HELP_GETSHARED_NONGCSTATIC_BASE
       jmp      G_M000_IG23
 
G_M000_IG35:                ;; offset=0x0475
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 1147

