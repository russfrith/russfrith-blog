; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Tier0 code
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
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x77E61E508C50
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
 
G_M000_IG05:                ;; offset=0x0159
       mov      eax, dword ptr [rbp-0x190]
       dec      eax
       mov      dword ptr [rbp-0x190], eax
       cmp      dword ptr [rbp-0x190], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0170
       lea      rdi, [rbp-0x190]
       mov      esi, 62
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x0181
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x77E61E508C50
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x019D
       call     G_M000_IG13
       nop      
 
G_M000_IG09:                ;; offset=0x01A3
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
       mov      rdi, 0x77E61E284F68
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       vmovups  xmm0, xmmword ptr [(reloc 0x77e6985445c8)]
       vmovups  xmmword ptr [rbp-0x140], xmm0
       jmp      G_M000_IG11
 
G_M000_IG10:                ;; offset=0x0219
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
 
G_M000_IG11:                ;; offset=0x02B8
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
       mov      rdi, 0x77E61E4E4F10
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
 
G_M000_IG12:                ;; offset=0x03B4
       add      rsp, 432
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x03BD
       sub      rsp, 24
 
G_M000_IG14:                ;; offset=0x03C1
       lea      rdi, [rbp-0x78]
       mov      rsi, 0x77E61E508C50
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG15:                ;; offset=0x03D6
       add      rsp, 24
       ret      
 
; Total bytes of code 987

; Assembly listing for method OrderLife.Pricing:Price(OrderLife.Order):OrderLife.PriceQuote (Tier1)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Tier1 code
; optimized code
; rbp based frame
; partially interruptible
; No PGO data
; 7 inlinees with PGO data; 37 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 296
       lea      rbp, [rsp+0x150]
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x001C
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      r12, gword ptr [rbx+0x10]
       mov      eax, dword ptr [r12+0x14]
       mov      dword ptr [rbp-0x13C], eax
       xor      edi, edi
       jmp      G_M000_IG06
 
G_M000_IG03:                ;; offset=0x003B
       mov      rsi, gword ptr [r12+0x08]
       cmp      edi, dword ptr [rsi+0x08]
       jae      G_M000_IG24
       mov      rsi, gword ptr [rsi+8*rdi+0x10]
       inc      edi
       mov      qword ptr [rbp-0x150], rdi
       mov      edi, dword ptr [rsi+0x18]
       mov      edx, dword ptr [rsi+0x1C]
       mov      r8, qword ptr [rsi+0x20]
       mov      esi, dword ptr [rsi+0x10]
       test     esi, esi
       jl       G_M000_IG18
 
G_M000_IG04:                ;; offset=0x006C
       xor      r9d, r9d
 
G_M000_IG05:                ;; offset=0x006F
       mov      esi, esi
       mov      dword ptr [rbp-0x68], edi
       mov      dword ptr [rbp-0x64], edx
       mov      qword ptr [rbp-0x60], r8
       mov      dword ptr [rbp-0x78], r9d
       xor      edi, edi
       mov      dword ptr [rbp-0x74], edi
       mov      qword ptr [rbp-0x70], rsi
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x68]
       mov      esi, dword ptr [rbp-0x64]
       mov      rdx, qword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x88], r15d
       mov      dword ptr [rbp-0x84], r14d
       mov      qword ptr [rbp-0x80], r13
       mov      dword ptr [rbp-0x98], edi
       mov      dword ptr [rbp-0x94], esi
       mov      qword ptr [rbp-0x90], rdx
       lea      rdi, [rbp-0x88]
       lea      rsi, [rbp-0x98]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0x88]
       mov      r14d, dword ptr [rbp-0x84]
       mov      r13, qword ptr [rbp-0x80]
       mov      eax, dword ptr [rbp-0x13C]
       mov      rdi, qword ptr [rbp-0x150]
 
G_M000_IG06:                ;; offset=0x00FA
       cmp      eax, dword ptr [r12+0x14]
       jne      G_M000_IG17
 
G_M000_IG07:                ;; offset=0x0105
       cmp      edi, dword ptr [r12+0x10]
       jb       G_M000_IG03
 
G_M000_IG08:                ;; offset=0x0110
       mov      dword ptr [rbp-0xA8], r15d
       mov      dword ptr [rbp-0xA4], r14d
       mov      qword ptr [rbp-0xA0], r13
       xor      edi, edi
       mov      dword ptr [rbp-0xB8], edi
 
G_M000_IG09:                ;; offset=0x012D
       mov      dword ptr [rbp-0xB4], edi
       mov      qword ptr [rbp-0xB0], 100
       mov      rdi, qword ptr [rbp-0xB0]
       mov      esi, dword ptr [rbp-0xB4]
       or       rdi, rsi
       je       G_M000_IG19
 
G_M000_IG10:                ;; offset=0x0154
       mov      rdi, qword ptr [rbp-0xA0]
       mov      esi, dword ptr [rbp-0xA4]
       or       rdi, rsi
       je       G_M000_IG21
       mov      eax, dword ptr [rbp-0xA8]
       sar      eax, 31
       mov      edi, dword ptr [rbp-0xB8]
       sar      edi, 31
       sub      eax, edi
       jne      G_M000_IG22
       lea      rdi, [rbp-0xA8]
       lea      rsi, [rbp-0xB8]
       call     [System.Decimal+DecCalc:VarDecCmpSub(byref,byref):int]
 
G_M000_IG11:                ;; offset=0x0198
       test     eax, eax
       jl       SHORT G_M000_IG13
 
G_M000_IG12:                ;; offset=0x019C
       mov      dword ptr [rbp-0xC8], r15d
       mov      dword ptr [rbp-0xC4], r14d
       mov      qword ptr [rbp-0xC0], r13
       mov      dword ptr [rbp-0xD8], 0x20000
       xor      edi, edi
       mov      dword ptr [rbp-0xD4], edi
       mov      qword ptr [rbp-0xD0], 5
       lea      rdi, [rbp-0xC8]
       lea      rsi, [rbp-0xD8]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0xC8]
       vmovups  xmmword ptr [rbp-0xE8], xmm0
       lea      rdi, [rbp-0xE8]
       mov      esi, 2
       xor      edx, edx
       call     [System.Decimal:Round(byref,int,int):System.Decimal]
       mov      qword ptr [rbp-0x48], rax
       mov      qword ptr [rbp-0x40], rdx
       jmp      SHORT G_M000_IG15
 
G_M000_IG13:                ;; offset=0x0210
       test     byte  ptr [(reloc 0x77e61e285288)], 1
       je       G_M000_IG23
 
G_M000_IG14:                ;; offset=0x021D
       vmovups  xmm0, xmmword ptr [(reloc 0x77e6985445c8)]
       vmovups  xmmword ptr [rbp-0x48], xmm0
 
G_M000_IG15:                ;; offset=0x022A
       mov      dword ptr [rbp-0xF8], r15d
       mov      dword ptr [rbp-0xF4], r14d
       mov      qword ptr [rbp-0xF0], r13
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0x108], xmm0
       lea      rdi, [rbp-0xF8]
       lea      rsi, [rbp-0x108]
       mov      edx, 1
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r12d, dword ptr [rbp-0xF8]
       mov      eax, dword ptr [rbp-0xF4]
       mov      dword ptr [rbp-0x140], eax
       mov      rcx, qword ptr [rbp-0xF0]
       mov      qword ptr [rbp-0x148], rcx
       mov      rdi, gword ptr [rbx+0x08]
       call     [OrderLife.Pricing:TaxRate(System.String):System.Decimal]
       mov      qword ptr [rbp-0x58], rax
       mov      qword ptr [rbp-0x50], rdx
       mov      dword ptr [rbp-0x118], r12d
       mov      ebx, dword ptr [rbp-0x140]
       mov      dword ptr [rbp-0x114], ebx
       mov      rbx, qword ptr [rbp-0x148]
       mov      qword ptr [rbp-0x110], rbx
       vmovups  xmm0, xmmword ptr [rbp-0x58]
       vmovups  xmmword ptr [rbp-0x128], xmm0
       lea      rdi, [rbp-0x118]
       lea      rsi, [rbp-0x128]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0x118]
       vmovups  xmmword ptr [rbp-0x138], xmm0
       lea      rdi, [rbp-0x138]
       mov      esi, 2
       xor      edx, edx
       call     [System.Decimal:Round(byref,int,int):System.Decimal]
       mov      qword ptr [rbp-0x38], rax
       mov      qword ptr [rbp-0x30], rdx
       mov      rdi, 0x77E61E4E4F10
       call     CORINFO_HELP_NEWSFAST
       mov      dword ptr [rax+0x08], r15d
       mov      dword ptr [rax+0x0C], r14d
       mov      qword ptr [rax+0x10], r13
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rax+0x18], xmm0
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rax+0x28], xmm0
 
G_M000_IG16:                ;; offset=0x0335
       add      rsp, 296
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG17:                ;; offset=0x0347
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG18:                ;; offset=0x034E
       mov      r9d, 0xFFFFFFFF80000000
       neg      esi
       jmp      G_M000_IG05
 
G_M000_IG19:                ;; offset=0x035B
       mov      rax, qword ptr [rbp-0xA0]
       mov      edi, dword ptr [rbp-0xA4]
       or       rdi, rax
       je       G_M000_IG12
 
G_M000_IG20:                ;; offset=0x0371
       mov      eax, dword ptr [rbp-0xA8]
       sar      eax, 31
       or       eax, 1
       jmp      G_M000_IG11
 
G_M000_IG21:                ;; offset=0x0382
       mov      eax, dword ptr [rbp-0xB8]
       sar      eax, 31
       or       eax, 1
       neg      eax
       jmp      G_M000_IG11
 
G_M000_IG22:                ;; offset=0x0395
       jmp      G_M000_IG11
 
G_M000_IG23:                ;; offset=0x039A
       mov      rdi, 0x77E61E284F68
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       jmp      G_M000_IG14
 
G_M000_IG24:                ;; offset=0x03AF
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 949

