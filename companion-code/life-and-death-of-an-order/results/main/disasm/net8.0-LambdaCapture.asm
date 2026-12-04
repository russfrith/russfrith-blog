; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 272
       vzeroupper 
       lea      rbp, [rsp+0x110]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x100], xmm8
       mov      rax, -192
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0x110], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x004D
       mov      rdi, 0x785098B94508
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       call     [OrderLife.Variants+<>c__DisplayClass10_0:.ctor():this]
       mov      rdi, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x78], rdi
       mov      rdi, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x80], rdi
       mov      dword ptr [rbp-0xE8], 0x3E8
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Region():System.String:this]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      rsi, 0x785112C307F0
       call     [System.String:op_Equality(System.String,System.String):bool]
       test     eax, eax
       jne      SHORT G_M000_IG03
       mov      rdi, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rdi
       mov      rdi, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rdi
       mov      rdi, 0x7850986B4D28
       mov      esi, 64
       call     CORINFO_HELP_GETSHARED_NONGCSTATIC_BASE
       vmovups  xmm0, xmmword ptr [(reloc 0x785112c31348)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x00EE
       mov      rdi, 0x785098B94C10
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rdi
       mov      rdi, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rdi
       mov      rdi, 0x7850986B4D28
       mov      esi, 64
       call     CORINFO_HELP_GETSHARED_NONGCSTATIC_BASE
       vmovups  xmm0, xmmword ptr [(reloc 0x785112c31348)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
 
G_M000_IG04:                ;; offset=0x0137
       mov      rdi, gword ptr [rbp-0x90]
       vmovdqu  xmm0, xmmword ptr [rbp-0xA0]
       vmovdqu  xmmword ptr [rdi+0x08], xmm0
       mov      rdi, 0x785098B93C50
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, gword ptr [rbp-0x88]
       mov      rdx, 0x785098B8A598
       call     [System.MulticastDelegate:CtorClosed(System.Object,long):this]
       mov      rdi, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0x38], rdi
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x48], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0xF8], rax
       mov      rdi, gword ptr [rbp-0xF8]
       lea      rsi, [rbp-0x60]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       nop      
 
G_M000_IG05:                ;; offset=0x01BA
       jmp      G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01BF
       mov      rdi, 0x785098B94C14
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x785098B94360
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x68], rax
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      rdi, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0xE0], rdi
       mov      rdi, gword ptr [rbp-0xE0]
       mov      rsi, 0x785098B94C18
       call     CORINFO_HELP_DELEGATEPROFILE32
       mov      rsi, gword ptr [rbp-0xE0]
       mov      gword ptr [rbp-0x100], rsi
       mov      rdi, gword ptr [rbp-0x100]
       mov      rsi, gword ptr [rbp-0x68]
       mov      rdi, gword ptr [rdi+0x08]
       mov      rax, gword ptr [rbp-0x100]
       call     [rax+0x18]System.Func`2[System.__Canon,System.Decimal]:Invoke(System.__Canon):System.Decimal:this
       mov      qword ptr [rbp-0xB8], rax
       mov      qword ptr [rbp-0xB0], rdx
       mov      rdi, qword ptr [rbp-0xC8]
       mov      rsi, qword ptr [rbp-0xC0]
       mov      rdx, qword ptr [rbp-0xB8]
       mov      rcx, qword ptr [rbp-0xB0]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD8], rax
       mov      qword ptr [rbp-0xD0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD8]
       vmovups  xmmword ptr [rbp-0x48], xmm0
 
G_M000_IG07:                ;; offset=0x0286
       mov      edi, dword ptr [rbp-0xE8]
       dec      edi
       mov      dword ptr [rbp-0xE8], edi
       cmp      dword ptr [rbp-0xE8], 0
       jg       SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x029D
       lea      rdi, [rbp-0xE8]
       mov      esi, 97
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG09:                ;; offset=0x02AE
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x785098B94360
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG06
 
G_M000_IG10:                ;; offset=0x02CA
       mov      rdi, rsp
       call     G_M000_IG14
 
G_M000_IG11:                ;; offset=0x02D2
       nop      
 
G_M000_IG12:                ;; offset=0x02D3
       mov      rdi, 0x785098B94D24
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x48]
       mov      rdx, qword ptr [rbp-0x40]
 
G_M000_IG13:                ;; offset=0x02EA
       add      rsp, 272
       pop      rbp
       ret      
 
G_M000_IG14:                ;; offset=0x02F3
       push     rbp
       sub      rsp, 16
       vzeroupper 
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x110]
 
G_M000_IG15:                ;; offset=0x0309
       mov      rdi, 0x785098B94D20
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x785098B94360
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG16:                ;; offset=0x032D
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 819

; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 272
       vzeroupper 
       lea      rbp, [rsp+0x110]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x100], xmm8
       mov      rax, -192
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0x110], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x004D
       mov      rdi, 0x785098B94508
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       call     [OrderLife.Variants+<>c__DisplayClass10_0:.ctor():this]
       mov      rdi, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x78], rdi
       mov      rdi, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x80], rdi
       mov      dword ptr [rbp-0xE8], 0x3E8
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Region():System.String:this]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      rsi, 0x785112C307F0
       call     [System.String:op_Equality(System.String,System.String):bool]
       test     eax, eax
       jne      SHORT G_M000_IG03
       mov      rdi, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rdi
       mov      rdi, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rdi
       vmovups  xmm0, xmmword ptr [(reloc 0x785112c31348)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x00DA
       mov      rdi, 0x785098B94C10
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rdi
       mov      rdi, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rdi
       vmovups  xmm0, xmmword ptr [(reloc 0x785112c31348)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
 
G_M000_IG04:                ;; offset=0x010F
       mov      rdi, gword ptr [rbp-0x90]
       vmovdqu  xmm0, xmmword ptr [rbp-0xA0]
       vmovdqu  xmmword ptr [rdi+0x08], xmm0
       mov      rdi, 0x785098B93C50
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, gword ptr [rbp-0x88]
       mov      rdx, 0x785098B8A598
       call     [System.MulticastDelegate:CtorClosed(System.Object,long):this]
       mov      rdi, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0x38], rdi
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x48], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0xF8], rax
       mov      rdi, gword ptr [rbp-0xF8]
       lea      rsi, [rbp-0x60]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       nop      
 
G_M000_IG05:                ;; offset=0x0192
       jmp      G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0197
       mov      rdi, 0x785098B94C14
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x785098B94360
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x68], rax
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      rdi, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0xE0], rdi
       mov      rdi, gword ptr [rbp-0xE0]
       mov      rsi, 0x785098B94C18
       call     CORINFO_HELP_DELEGATEPROFILE32
       mov      rsi, gword ptr [rbp-0xE0]
       mov      gword ptr [rbp-0x100], rsi
       mov      rdi, gword ptr [rbp-0x100]
       mov      rsi, gword ptr [rbp-0x68]
       mov      rdi, gword ptr [rdi+0x08]
       mov      rax, gword ptr [rbp-0x100]
       call     [rax+0x18]System.Func`2[System.__Canon,System.Decimal]:Invoke(System.__Canon):System.Decimal:this
       mov      qword ptr [rbp-0xB8], rax
       mov      qword ptr [rbp-0xB0], rdx
       mov      rdi, qword ptr [rbp-0xC8]
       mov      rsi, qword ptr [rbp-0xC0]
       mov      rdx, qword ptr [rbp-0xB8]
       mov      rcx, qword ptr [rbp-0xB0]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD8], rax
       mov      qword ptr [rbp-0xD0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD8]
       vmovups  xmmword ptr [rbp-0x48], xmm0
 
G_M000_IG07:                ;; offset=0x025E
       mov      edi, dword ptr [rbp-0xE8]
       dec      edi
       mov      dword ptr [rbp-0xE8], edi
       cmp      dword ptr [rbp-0xE8], 0
       jg       SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x0275
       lea      rdi, [rbp-0xE8]
       mov      esi, 97
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG09:                ;; offset=0x0286
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x785098B94360
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG06
 
G_M000_IG10:                ;; offset=0x02A2
       mov      rdi, rsp
       call     G_M000_IG14
 
G_M000_IG11:                ;; offset=0x02AA
       nop      
 
G_M000_IG12:                ;; offset=0x02AB
       mov      rdi, 0x785098B94D24
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x48]
       mov      rdx, qword ptr [rbp-0x40]
 
G_M000_IG13:                ;; offset=0x02C2
       add      rsp, 272
       pop      rbp
       ret      
 
G_M000_IG14:                ;; offset=0x02CB
       push     rbp
       sub      rsp, 16
       vzeroupper 
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x110]
 
G_M000_IG15:                ;; offset=0x02E1
       mov      rdi, 0x785098B94D20
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x785098B94360
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG16:                ;; offset=0x0305
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 779

; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 66640
; 4 inlinees with PGO data; 22 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 152
       vzeroupper 
       lea      rbp, [rsp+0xC0]
       xor      eax, eax
       mov      qword ptr [rbp-0x38], rax
       mov      qword ptr [rbp-0x30], rax
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x0029
       mov      rdi, 0x785098B94508
       call     CORINFO_HELP_NEWSFAST
       mov      r15, rax
       mov      rdi, gword ptr [rbx+0x08]
       test     rdi, rdi
       je       SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x0044
       mov      edi, dword ptr [rdi+0x08]
 
G_M000_IG04:                ;; offset=0x0047
       vmovups  xmm0, xmmword ptr [(reloc 0x785112c31348)]
       vmovups  xmmword ptr [r15+0x08], xmm0
       mov      rdi, 0x785098B93C50
       call     CORINFO_HELP_NEWSFAST
       mov      r14, rax
       lea      rdi, bword ptr [r14+0x08]
       mov      rsi, r15
       call     CORINFO_HELP_ASSIGN_REF
       mov      rdi, 0x785098B8A598
       mov      qword ptr [r14+0x18], rdi
       xor      r15d, r15d
       xor      r13d, r13d
       xor      r12d, r12d
       mov      rbx, gword ptr [rbx+0x10]
       mov      eax, dword ptr [rbx+0x14]
       xor      edi, edi
       mov      dword ptr [rbp-0xB0], eax
       mov      rsi, 0x785098B8A598
       cmp      qword ptr [r14+0x18], rsi
       jne      G_M000_IG14
       jmp      G_M000_IG08
 
G_M000_IG05:                ;; offset=0x00B2
       mov      r8, gword ptr [r14+0x08]
       mov      gword ptr [rbp-0xB8], r8
       mov      r9d, dword ptr [rsi+0x18]
       mov      r10d, dword ptr [rsi+0x1C]
       mov      r11, qword ptr [rsi+0x20]
       mov      ecx, dword ptr [rsi+0x10]
       test     ecx, ecx
       jl       G_M000_IG20
 
G_M000_IG06:                ;; offset=0x00D4
       xor      edx, edx
 
G_M000_IG07:                ;; offset=0x00D6
       mov      ecx, ecx
       mov      dword ptr [rbp-0x58], r9d
       mov      dword ptr [rbp-0x54], r10d
       mov      qword ptr [rbp-0x50], r11
       mov      dword ptr [rbp-0x68], edx
       xor      esi, esi
       mov      dword ptr [rbp-0x64], esi
       mov      qword ptr [rbp-0x60], rcx
       lea      rdi, [rbp-0x58]
       lea      rsi, [rbp-0x68]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0x58]
       vmovups  xmmword ptr [rbp-0x78], xmm0
       mov      rax, gword ptr [rbp-0xB8]
       vmovups  xmm0, xmmword ptr [rax+0x08]
       vmovups  xmmword ptr [rbp-0x88], xmm0
       lea      rdi, [rbp-0x78]
       lea      rsi, [rbp-0x88]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      eax, dword ptr [rbp-0x78]
       mov      ecx, dword ptr [rbp-0x74]
       mov      r8, qword ptr [rbp-0x70]
       mov      dword ptr [rbp-0x98], r15d
       mov      dword ptr [rbp-0x94], r13d
       mov      qword ptr [rbp-0x90], r12
       mov      dword ptr [rbp-0xA8], eax
       mov      dword ptr [rbp-0xA4], ecx
       mov      qword ptr [rbp-0xA0], r8
       lea      rdi, [rbp-0x98]
       lea      rsi, [rbp-0xA8]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0x98]
       mov      r13d, dword ptr [rbp-0x94]
       mov      r12, qword ptr [rbp-0x90]
       mov      eax, dword ptr [rbp-0xB0]
       mov      edi, dword ptr [rbp-0xAC]
 
G_M000_IG08:                ;; offset=0x0196
       mov      rcx, rbx
       cmp      eax, dword ptr [rcx+0x14]
       jne      G_M000_IG23
 
G_M000_IG09:                ;; offset=0x01A2
       mov      esi, dword ptr [rbx+0x10]
       cmp      edi, esi
       jae      SHORT G_M000_IG11
 
G_M000_IG10:                ;; offset=0x01A9
       mov      rdx, gword ptr [rbx+0x08]
       cmp      edi, dword ptr [rdx+0x08]
       jae      G_M000_IG24
       mov      esi, edi
       mov      rsi, gword ptr [rdx+8*rsi+0x10]
       inc      edi
       mov      dword ptr [rbp-0xAC], edi
       jmp      G_M000_IG05
 
G_M000_IG11:                ;; offset=0x01CA
       mov      dword ptr [rbp-0x38], r15d
       mov      dword ptr [rbp-0x34], r13d
       mov      qword ptr [rbp-0x30], r12
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG12:                ;; offset=0x01DE
       add      rsp, 152
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG13:                ;; offset=0x01F0
       mov      dword ptr [rbp-0x98], r15d
       mov      dword ptr [rbp-0x94], r13d
       mov      qword ptr [rbp-0x90], r12
       mov      dword ptr [rbp-0xA8], eax
       mov      dword ptr [rbp-0xA4], ecx
       mov      qword ptr [rbp-0xA0], r8
       lea      rdi, [rbp-0x98]
       lea      rsi, [rbp-0xA8]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0x98]
       mov      r13d, dword ptr [rbp-0x94]
       mov      r12, qword ptr [rbp-0x90]
       mov      eax, dword ptr [rbp-0xB0]
       mov      edi, dword ptr [rbp-0xAC]
 
G_M000_IG14:                ;; offset=0x024F
       mov      rcx, rbx
       cmp      eax, dword ptr [rcx+0x14]
       jne      G_M000_IG23
 
G_M000_IG15:                ;; offset=0x025B
       mov      esi, dword ptr [rbx+0x10]
       cmp      edi, esi
       jae      G_M000_IG11
 
G_M000_IG16:                ;; offset=0x0266
       mov      rdx, gword ptr [rbx+0x08]
       cmp      edi, dword ptr [rdx+0x08]
       jae      G_M000_IG24
       mov      esi, edi
       mov      rsi, gword ptr [rdx+8*rsi+0x10]
       inc      edi
       mov      dword ptr [rbp-0xAC], edi
       mov      rcx, 0x785098B8A598
       cmp      qword ptr [r14+0x18], rcx
       jne      G_M000_IG22
 
G_M000_IG17:                ;; offset=0x0296
       mov      rcx, gword ptr [r14+0x08]
       mov      gword ptr [rbp-0xB8], rcx
       mov      r9d, dword ptr [rsi+0x18]
       mov      r10d, dword ptr [rsi+0x1C]
       mov      r11, qword ptr [rsi+0x20]
       mov      esi, dword ptr [rsi+0x10]
       test     esi, esi
       jl       SHORT G_M000_IG21
 
G_M000_IG18:                ;; offset=0x02B4
       xor      edx, edx
 
G_M000_IG19:                ;; offset=0x02B6
       mov      esi, esi
       mov      dword ptr [rbp-0x58], r9d
       mov      dword ptr [rbp-0x54], r10d
       mov      qword ptr [rbp-0x50], r11
       mov      dword ptr [rbp-0x68], edx
       xor      edx, edx
       mov      dword ptr [rbp-0x64], edx
       mov      qword ptr [rbp-0x60], rsi
       lea      rdi, [rbp-0x58]
       lea      rsi, [rbp-0x68]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       vmovups  xmm0, xmmword ptr [rbp-0x58]
       vmovups  xmmword ptr [rbp-0x78], xmm0
       mov      rdi, gword ptr [rbp-0xB8]
       vmovups  xmm0, xmmword ptr [rdi+0x08]
       vmovups  xmmword ptr [rbp-0x88], xmm0
       lea      rdi, [rbp-0x78]
       lea      rsi, [rbp-0x88]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      eax, dword ptr [rbp-0x78]
       mov      ecx, dword ptr [rbp-0x74]
       mov      r8, qword ptr [rbp-0x70]
       jmp      G_M000_IG13
 
G_M000_IG20:                ;; offset=0x031C
       mov      edx, 0xFFFFFFFF80000000
       neg      ecx
       jmp      G_M000_IG07
 
G_M000_IG21:                ;; offset=0x0328
       mov      edx, 0xFFFFFFFF80000000
       neg      esi
       jmp      SHORT G_M000_IG19
 
G_M000_IG22:                ;; offset=0x0331
       mov      rdi, gword ptr [r14+0x08]
       call     [r14+0x18]System.Func`2[System.__Canon,System.Decimal]:Invoke(System.__Canon):System.Decimal:this
       mov      qword ptr [rbp-0x48], rax
       mov      qword ptr [rbp-0x40], rdx
       mov      eax, dword ptr [rbp-0x48]
       mov      ecx, dword ptr [rbp-0x44]
       mov      r8, qword ptr [rbp-0x40]
       jmp      G_M000_IG13
 
G_M000_IG23:                ;; offset=0x0350
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG24:                ;; offset=0x0357
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 861

