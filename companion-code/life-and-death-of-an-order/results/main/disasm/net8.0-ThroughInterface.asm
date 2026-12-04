; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 176
       lea      rbp, [rsp+0xB0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0xA0], xmm8
       mov      rax, -96
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0xB0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x004A
       mov      rdi, 0x7C7A516E44F8
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x60]
       call     [OrderLife.LineAccumulator:.ctor():this]
       mov      rdi, gword ptr [rbp-0x60]
       mov      gword ptr [rbp-0x38], rdi
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, gword ptr [rbp-0x90]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0x88], 0x3E8
 
G_M000_IG03:                ;; offset=0x009F
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00A1
       mov      rdi, 0x7C7A516E4630
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7C7A516E4320
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rdi, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x78], rdi
       mov      rdi, gword ptr [rbp-0x78]
       mov      rsi, 0x7C7A516E4638
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x98], rdi
       mov      rdi, gword ptr [rbp-0x98]
       mov      rsi, gword ptr [rbp-0x58]
       mov      r11, 0x7C7A50500020
       call     [r11]OrderLife.ILineAccumulator:Add(OrderLife.OrderLine):this
 
G_M000_IG05:                ;; offset=0x0106
       mov      edi, dword ptr [rbp-0x88]
       dec      edi
       mov      dword ptr [rbp-0x88], edi
       cmp      dword ptr [rbp-0x88], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x011D
       lea      rdi, [rbp-0x88]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x012E
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7C7A516E4320
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x014A
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0152
       nop      
 
G_M000_IG10:                ;; offset=0x0153
       mov      rdi, 0x7C7A516E4744
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x80], rdi
       mov      rdi, gword ptr [rbp-0x80]
       mov      rsi, 0x7C7A516E4748
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0xA0], rdi
       mov      rdi, gword ptr [rbp-0xA0]
       mov      r11, 0x7C7A50500028
       call     [r11]OrderLife.ILineAccumulator:get_Subtotal():System.Decimal:this
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG11:                ;; offset=0x01AC
       add      rsp, 176
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x01B5
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xB0]
 
G_M000_IG13:                ;; offset=0x01C8
       mov      rdi, 0x7C7A516E4740
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7C7A516E4320
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x01EC
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 498

; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 176
       lea      rbp, [rsp+0xB0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0xA0], xmm8
       mov      rax, -96
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0xB0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x004A
       mov      rdi, 0x7C7A516E44F8
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x60]
       call     [OrderLife.LineAccumulator:.ctor():this]
       mov      rdi, gword ptr [rbp-0x60]
       mov      gword ptr [rbp-0x38], rdi
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, gword ptr [rbp-0x90]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0x88], 0x3E8
 
G_M000_IG03:                ;; offset=0x009F
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00A1
       mov      rdi, 0x7C7A516E4630
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7C7A516E4320
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rdi, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x78], rdi
       mov      rdi, gword ptr [rbp-0x78]
       mov      rsi, 0x7C7A516E4638
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x98], rdi
       mov      rdi, gword ptr [rbp-0x98]
       mov      rsi, gword ptr [rbp-0x58]
       mov      r11, 0x7C7A50500040
       call     [r11]OrderLife.ILineAccumulator:Add(OrderLife.OrderLine):this
 
G_M000_IG05:                ;; offset=0x0106
       mov      edi, dword ptr [rbp-0x88]
       dec      edi
       mov      dword ptr [rbp-0x88], edi
       cmp      dword ptr [rbp-0x88], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x011D
       lea      rdi, [rbp-0x88]
       mov      esi, 35
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x012E
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7C7A516E4320
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x014A
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0152
       nop      
 
G_M000_IG10:                ;; offset=0x0153
       mov      rdi, 0x7C7A516E4744
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0x80], rdi
       mov      rdi, gword ptr [rbp-0x80]
       mov      rsi, 0x7C7A516E4748
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0xA0], rdi
       mov      rdi, gword ptr [rbp-0xA0]
       mov      r11, 0x7C7A50500048
       call     [r11]OrderLife.ILineAccumulator:get_Subtotal():System.Decimal:this
       mov      qword ptr [rbp-0x70], rax
       mov      qword ptr [rbp-0x68], rdx
       mov      rax, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x68]
 
G_M000_IG11:                ;; offset=0x01AC
       add      rsp, 176
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x01B5
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xB0]
 
G_M000_IG13:                ;; offset=0x01C8
       mov      rdi, 0x7C7A516E4740
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7C7A516E4320
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x01EC
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 498

; Assembly listing for method OrderLife.Variants:ThroughInterface(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 79280
; 3 inlinees with PGO data; 18 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 104
       vzeroupper 
       lea      rbp, [rsp+0x90]
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x001C
       mov      rdi, 0x7C7A516E44F8
       call     CORINFO_HELP_NEWSFAST
       mov      r15, rax
       mov      rbx, gword ptr [rbx+0x10]
       mov      r14d, dword ptr [rbx+0x14]
       xor      r13d, r13d
       jmp      G_M000_IG06
 
G_M000_IG03:                ;; offset=0x003E
       mov      r12d, dword ptr [r15+0x10]
       mov      eax, dword ptr [r15+0x14]
       mov      dword ptr [rbp-0x7C], eax
       mov      rcx, qword ptr [r15+0x18]
       mov      qword ptr [rbp-0x88], rcx
       mov      esi, dword ptr [rdi+0x18]
       mov      edx, dword ptr [rdi+0x1C]
       mov      r8, qword ptr [rdi+0x20]
       mov      edi, dword ptr [rdi+0x10]
       test     edi, edi
       jl       G_M000_IG12
 
G_M000_IG04:                ;; offset=0x0069
       xor      r9d, r9d
 
G_M000_IG05:                ;; offset=0x006C
       mov      edi, edi
       mov      dword ptr [rbp-0x48], esi
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], r8
       mov      dword ptr [rbp-0x58], r9d
       xor      esi, esi
       mov      dword ptr [rbp-0x54], esi
       mov      qword ptr [rbp-0x50], rdi
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x48]
       mov      esi, dword ptr [rbp-0x44]
       mov      rdx, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], r12d
       mov      r12d, dword ptr [rbp-0x7C]
       mov      dword ptr [rbp-0x64], r12d
       mov      r12, qword ptr [rbp-0x88]
       mov      qword ptr [rbp-0x60], r12
       mov      dword ptr [rbp-0x78], edi
       mov      dword ptr [rbp-0x74], esi
       mov      qword ptr [rbp-0x70], rdx
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       vmovups  xmm0, xmmword ptr [rbp-0x68]
       vmovups  xmmword ptr [r15+0x10], xmm0
       inc      dword ptr [r15+0x08]
 
G_M000_IG06:                ;; offset=0x00DD
       mov      rdi, rbx
       cmp      r14d, dword ptr [rdi+0x14]
       jne      SHORT G_M000_IG11
 
G_M000_IG07:                ;; offset=0x00E6
       mov      edi, dword ptr [rbx+0x10]
       cmp      r13d, edi
       jae      SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x00EE
       mov      rdi, gword ptr [rbx+0x08]
       cmp      r13d, dword ptr [rdi+0x08]
       jae      SHORT G_M000_IG13
       mov      esi, r13d
       mov      rdi, gword ptr [rdi+8*rsi+0x10]
       inc      r13d
       jmp      G_M000_IG03
 
G_M000_IG09:                ;; offset=0x0108
       vmovups  xmm0, xmmword ptr [r15+0x10]
       vmovups  xmmword ptr [rbp-0x38], xmm0
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG10:                ;; offset=0x011B
       add      rsp, 104
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x012A
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG12:                ;; offset=0x0131
       mov      r9d, 0xFFFFFFFF80000000
       neg      edi
       jmp      G_M000_IG05
 
G_M000_IG13:                ;; offset=0x013E
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 324

