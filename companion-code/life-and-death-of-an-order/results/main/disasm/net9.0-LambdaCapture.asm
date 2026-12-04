; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 272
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
 
G_M000_IG02:                ;; offset=0x004A
       mov      rdi, 0x78AE1C40F1A8
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       call     [OrderLife.Variants+<>c__DisplayClass10_0:.ctor():this]
       mov      rax, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x78], rax
       mov      rax, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x80], rax
       mov      dword ptr [rbp-0xE8], 0x3E8
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Region():System.String:this]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      rsi, 0x78AE964DC9F8
       call     [System.String:op_Equality(System.String,System.String):ubyte]
       test     eax, eax
       jne      SHORT G_M000_IG03
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, 0x78AE1C0B06C0
       call     CORINFO_HELP_GET_GCSTATIC_BASE
       vmovups  xmm0, xmmword ptr [(reloc 0x78ae964dd038)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x00E6
       mov      rdi, 0x78AE1C40FBF8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       mov      rdi, 0x78AE1C0B06C0
       call     CORINFO_HELP_GET_GCSTATIC_BASE
       vmovups  xmm0, xmmword ptr [(reloc 0x78ae964dd038)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
 
G_M000_IG04:                ;; offset=0x012A
       mov      rax, gword ptr [rbp-0x90]
       vmovdqu  xmm0, xmmword ptr [rbp-0xA0]
       vmovdqu  xmmword ptr [rax+0x08], xmm0
       mov      rdi, 0x78AE1C40E818
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, gword ptr [rbp-0x88]
       mov      rdx, 0x78AE1C4102D0
       call     [System.MulticastDelegate:CtorClosed(System.Object,long):this]
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0x38], rax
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
 
G_M000_IG05:                ;; offset=0x01AD
       jmp      G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01B2
       mov      rdi, 0x78AE1C40FBFC
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x78AE1C40EFE8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x68], rax
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      rsi, 0x78AE1C40FC00
       call     CORINFO_HELP_DELEGATEPROFILE32
       mov      rax, gword ptr [rbp-0xE0]
       mov      gword ptr [rbp-0x100], rax
       mov      rax, gword ptr [rbp-0x100]
       mov      rsi, gword ptr [rbp-0x68]
       mov      rdi, gword ptr [rax+0x08]
       mov      rax, gword ptr [rbp-0x100]
       call     [rax+0x18]System.Func`2[System.__Canon,System.Decimal]:Invoke(System.__Canon):System.Decimal:this
       mov      qword ptr [rbp-0xB8], rax
       mov      qword ptr [rbp-0xB0], rdx
       mov      rdx, qword ptr [rbp-0xB8]
       mov      rcx, qword ptr [rbp-0xB0]
       mov      rdi, qword ptr [rbp-0xC8]
       mov      rsi, qword ptr [rbp-0xC0]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD8], rax
       mov      qword ptr [rbp-0xD0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD8]
       vmovups  xmmword ptr [rbp-0x48], xmm0
 
G_M000_IG07:                ;; offset=0x0279
       mov      eax, dword ptr [rbp-0xE8]
       dec      eax
       mov      dword ptr [rbp-0xE8], eax
       cmp      dword ptr [rbp-0xE8], 0
       jg       SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x0290
       lea      rdi, [rbp-0xE8]
       mov      esi, 97
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG09:                ;; offset=0x02A1
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x78AE1C40EFE8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():ubyte:this]
       test     eax, eax
       jne      G_M000_IG06
 
G_M000_IG10:                ;; offset=0x02BD
       mov      rdi, rsp
 
G_M000_IG11:                ;; offset=0x02C0
       call     G_M000_IG14
       nop      
 
G_M000_IG12:                ;; offset=0x02C6
       mov      rdi, 0x78AE1C40FD0C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x48]
       mov      rdx, qword ptr [rbp-0x40]
 
G_M000_IG13:                ;; offset=0x02DD
       add      rsp, 272
       pop      rbp
       ret      
 
G_M000_IG14:                ;; offset=0x02E6
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x110]
 
G_M000_IG15:                ;; offset=0x02F9
       mov      rdi, 0x78AE1C40FD08
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x78AE1C40EFE8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG16:                ;; offset=0x031D
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 803

; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 272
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
 
G_M000_IG02:                ;; offset=0x004A
       mov      rdi, 0x78AE1C40F1A8
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       call     [OrderLife.Variants+<>c__DisplayClass10_0:.ctor():this]
       mov      rax, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x78], rax
       mov      rax, gword ptr [rbp-0x70]
       mov      gword ptr [rbp-0x80], rax
       mov      dword ptr [rbp-0xE8], 0x3E8
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Region():System.String:this]
       mov      gword ptr [rbp-0xF0], rax
       mov      rdi, gword ptr [rbp-0xF0]
       mov      rsi, 0x78AE964DC9F8
       call     [System.String:op_Equality(System.String,System.String):ubyte]
       test     eax, eax
       jne      SHORT G_M000_IG03
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       vmovups  xmm0, xmmword ptr [(reloc 0x78ae964dd038)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x00D7
       mov      rdi, 0x78AE1C40FBF8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x78]
       mov      gword ptr [rbp-0x88], rax
       mov      rax, gword ptr [rbp-0x80]
       mov      gword ptr [rbp-0x90], rax
       vmovups  xmm0, xmmword ptr [(reloc 0x78ae964dd038)]
       vmovups  xmmword ptr [rbp-0xA0], xmm0
 
G_M000_IG04:                ;; offset=0x010C
       mov      rax, gword ptr [rbp-0x90]
       vmovdqu  xmm0, xmmword ptr [rbp-0xA0]
       vmovdqu  xmmword ptr [rax+0x08], xmm0
       mov      rdi, 0x78AE1C40E818
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, gword ptr [rbp-0x88]
       mov      rdx, 0x78AE1C4102D0
       call     [System.MulticastDelegate:CtorClosed(System.Object,long):this]
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0x38], rax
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
 
G_M000_IG05:                ;; offset=0x018F
       jmp      G_M000_IG07
 
G_M000_IG06:                ;; offset=0x0194
       mov      rdi, 0x78AE1C40FBFC
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x78AE1C40EFE8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x68], rax
       vmovups  xmm0, xmmword ptr [rbp-0x48]
       vmovups  xmmword ptr [rbp-0xC8], xmm0
       mov      rax, gword ptr [rbp-0x38]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      rsi, 0x78AE1C40FC00
       call     CORINFO_HELP_DELEGATEPROFILE32
       mov      rax, gword ptr [rbp-0xE0]
       mov      gword ptr [rbp-0x100], rax
       mov      rax, gword ptr [rbp-0x100]
       mov      rsi, gword ptr [rbp-0x68]
       mov      rdi, gword ptr [rax+0x08]
       mov      rax, gword ptr [rbp-0x100]
       call     [rax+0x18]System.Func`2[System.__Canon,System.Decimal]:Invoke(System.__Canon):System.Decimal:this
       mov      qword ptr [rbp-0xB8], rax
       mov      qword ptr [rbp-0xB0], rdx
       mov      rdx, qword ptr [rbp-0xB8]
       mov      rcx, qword ptr [rbp-0xB0]
       mov      rdi, qword ptr [rbp-0xC8]
       mov      rsi, qword ptr [rbp-0xC0]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xD8], rax
       mov      qword ptr [rbp-0xD0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xD8]
       vmovups  xmmword ptr [rbp-0x48], xmm0
 
G_M000_IG07:                ;; offset=0x025B
       mov      eax, dword ptr [rbp-0xE8]
       dec      eax
       mov      dword ptr [rbp-0xE8], eax
       cmp      dword ptr [rbp-0xE8], 0
       jg       SHORT G_M000_IG09
 
G_M000_IG08:                ;; offset=0x0272
       lea      rdi, [rbp-0xE8]
       mov      esi, 97
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG09:                ;; offset=0x0283
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x78AE1C40EFE8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():ubyte:this]
       test     eax, eax
       jne      G_M000_IG06
 
G_M000_IG10:                ;; offset=0x029F
       mov      rdi, rsp
 
G_M000_IG11:                ;; offset=0x02A2
       call     G_M000_IG14
       nop      
 
G_M000_IG12:                ;; offset=0x02A8
       mov      rdi, 0x78AE1C40FD0C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x48]
       mov      rdx, qword ptr [rbp-0x40]
 
G_M000_IG13:                ;; offset=0x02BF
       add      rsp, 272
       pop      rbp
       ret      
 
G_M000_IG14:                ;; offset=0x02C8
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x110]
 
G_M000_IG15:                ;; offset=0x02DB
       mov      rdi, 0x78AE1C40FD08
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x60]
       mov      rsi, 0x78AE1C40EFE8
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG16:                ;; offset=0x02FF
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 773

; Assembly listing for method OrderLife.Variants:LambdaCapture(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; partially interruptible
; with Dynamic PGO: fgCalledCount is 60248
; 4 inlinees with PGO data; 22 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 152
       lea      rbp, [rsp+0xC0]
       xor      eax, eax
       mov      qword ptr [rbp-0x38], rax
       mov      qword ptr [rbp-0x30], rax
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x0026
       mov      rdi, 0x78AE1C40F1A8
       call     CORINFO_HELP_NEWSFAST
       mov      r15, rax
       mov      rdi, gword ptr [rbx+0x08]
       test     rdi, rdi
       je       SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x0041
       mov      edi, dword ptr [rdi+0x08]
 
G_M000_IG04:                ;; offset=0x0044
       vmovups  xmm0, xmmword ptr [(reloc 0x78ae964dd038)]
       vmovups  xmmword ptr [r15+0x08], xmm0
       mov      rdi, 0x78AE1C40E818
       call     CORINFO_HELP_NEWSFAST
       mov      r14, rax
       lea      rdi, bword ptr [r14+0x08]
       mov      rsi, r15
       call     CORINFO_HELP_ASSIGN_REF
       mov      rdi, 0x78AE1C4102D0
       mov      qword ptr [r14+0x18], rdi
       xor      r15d, r15d
       xor      r13d, r13d
       xor      r12d, r12d
       mov      rbx, gword ptr [rbx+0x10]
       mov      eax, dword ptr [rbx+0x14]
       xor      edi, edi
       mov      dword ptr [rbp-0xB0], eax
       mov      rsi, 0x78AE1C4102D0
       cmp      qword ptr [r14+0x18], rsi
       jne      G_M000_IG12
       jmp      G_M000_IG07
 
G_M000_IG05:                ;; offset=0x00AF
       mov      ecx, 0xFFFFFFFF80000000
       neg      r11d
 
G_M000_IG06:                ;; offset=0x00B7
       mov      r11d, r11d
       mov      dword ptr [rbp-0x58], r8d
       mov      dword ptr [rbp-0x54], r9d
       mov      qword ptr [rbp-0x50], r10
       mov      dword ptr [rbp-0x68], ecx
       xor      esi, esi
       mov      dword ptr [rbp-0x64], esi
       mov      qword ptr [rbp-0x60], r11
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
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,ubyte)]
       mov      r15d, dword ptr [rbp-0x98]
       mov      r13d, dword ptr [rbp-0x94]
       mov      r12, qword ptr [rbp-0x90]
       mov      eax, dword ptr [rbp-0xB0]
       mov      edi, dword ptr [rbp-0xAC]
 
G_M000_IG07:                ;; offset=0x0178
       cmp      eax, dword ptr [rbx+0x14]
       jne      G_M000_IG17
 
G_M000_IG08:                ;; offset=0x0181
       cmp      edi, dword ptr [rbx+0x10]
       jae      G_M000_IG17
 
G_M000_IG09:                ;; offset=0x018A
       mov      rcx, gword ptr [rbx+0x08]
       cmp      edi, dword ptr [rcx+0x08]
       jae      G_M000_IG23
       mov      esi, edi
       mov      rsi, gword ptr [rcx+8*rsi+0x10]
       inc      edi
       mov      dword ptr [rbp-0xAC], edi
       mov      rdx, gword ptr [r14+0x08]
       mov      gword ptr [rbp-0xB8], rdx
       mov      r8d, dword ptr [rsi+0x18]
       mov      r9d, dword ptr [rsi+0x1C]
       mov      r10, qword ptr [rsi+0x20]
       mov      r11d, dword ptr [rsi+0x10]
       test     r11d, r11d
       jl       G_M000_IG05
 
G_M000_IG10:                ;; offset=0x01CA
       xor      ecx, ecx
       jmp      G_M000_IG06
 
G_M000_IG11:                ;; offset=0x01D1
       mov      dword ptr [rbp-0x98], r15d
       mov      dword ptr [rbp-0x94], r13d
       mov      qword ptr [rbp-0x90], r12
       mov      dword ptr [rbp-0xA8], eax
       mov      dword ptr [rbp-0xA4], ecx
       mov      qword ptr [rbp-0xA0], r8
       lea      rdi, [rbp-0x98]
       lea      rsi, [rbp-0xA8]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,ubyte)]
       mov      r15d, dword ptr [rbp-0x98]
       mov      r13d, dword ptr [rbp-0x94]
       mov      r12, qword ptr [rbp-0x90]
       mov      eax, dword ptr [rbp-0xB0]
       mov      edi, dword ptr [rbp-0xAC]
 
G_M000_IG12:                ;; offset=0x0230
       cmp      eax, dword ptr [rbx+0x14]
       jne      G_M000_IG17
 
G_M000_IG13:                ;; offset=0x0239
       cmp      edi, dword ptr [rbx+0x10]
       jae      G_M000_IG17
 
G_M000_IG14:                ;; offset=0x0242
       mov      rcx, gword ptr [rbx+0x08]
       cmp      edi, dword ptr [rcx+0x08]
       jae      G_M000_IG23
       mov      esi, edi
       mov      rsi, gword ptr [rcx+8*rsi+0x10]
       inc      edi
       mov      dword ptr [rbp-0xAC], edi
       mov      rcx, 0x78AE1C4102D0
       cmp      qword ptr [r14+0x18], rcx
       jne      G_M000_IG21
       mov      rcx, gword ptr [r14+0x08]
       mov      gword ptr [rbp-0xB8], rcx
       mov      r8d, dword ptr [rsi+0x18]
       mov      r9d, dword ptr [rsi+0x1C]
       mov      r10, qword ptr [rsi+0x20]
       mov      r11d, dword ptr [rsi+0x10]
       test     r11d, r11d
       jl       G_M000_IG20
 
G_M000_IG15:                ;; offset=0x0296
       xor      esi, esi
 
G_M000_IG16:                ;; offset=0x0298
       mov      r11d, r11d
       mov      dword ptr [rbp-0x58], r8d
       mov      dword ptr [rbp-0x54], r9d
       mov      qword ptr [rbp-0x50], r10
       mov      dword ptr [rbp-0x68], esi
       xor      esi, esi
       mov      dword ptr [rbp-0x64], esi
       mov      qword ptr [rbp-0x60], r11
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
       jmp      G_M000_IG11
 
G_M000_IG17:                ;; offset=0x02FF
       mov      eax, dword ptr [rbp-0xB0]
       cmp      eax, dword ptr [rbx+0x14]
       jne      SHORT G_M000_IG22
 
G_M000_IG18:                ;; offset=0x030A
       mov      dword ptr [rbp-0x38], r15d
       mov      dword ptr [rbp-0x34], r13d
       mov      qword ptr [rbp-0x30], r12
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG19:                ;; offset=0x031E
       add      rsp, 152
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG20:                ;; offset=0x0330
       mov      esi, 0xFFFFFFFF80000000
       neg      r11d
       jmp      G_M000_IG16
 
G_M000_IG21:                ;; offset=0x033D
       mov      rdi, gword ptr [r14+0x08]
       call     [r14+0x18]System.Func`2[System.__Canon,System.Decimal]:Invoke(System.__Canon):System.Decimal:this
       mov      qword ptr [rbp-0x48], rax
       mov      qword ptr [rbp-0x40], rdx
       mov      eax, dword ptr [rbp-0x48]
       mov      ecx, dword ptr [rbp-0x44]
       mov      r8, qword ptr [rbp-0x40]
       jmp      G_M000_IG11
 
G_M000_IG22:                ;; offset=0x035C
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG23:                ;; offset=0x0363
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 873

