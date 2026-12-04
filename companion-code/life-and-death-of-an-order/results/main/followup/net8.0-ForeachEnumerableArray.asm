; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 240
       vzeroupper 
       lea      rbp, [rsp+0xF0]
       xor      eax, eax
       mov      qword ptr [rbp-0xE8], rax
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0xE0], xmm8
       vmovdqa  xmmword ptr [rbp-0xD0], xmm8
       mov      rax, -144
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0xF0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x005E
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       mov      gword ptr [rbp-0xA8], rdi
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, 0x78E653AC8D60
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rdi
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x78E6528E0028
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xC8], 0x3E8
 
G_M000_IG03:                ;; offset=0x00B8
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00BD
       mov      rdi, 0x78E653AC8E68
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rdi
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x78E653AC8E70
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rdi
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x78E6528E0038
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      gword ptr [rbp-0x50], rax
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0x70], xmm0
       mov      rdi, gword ptr [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_UnitPrice():System.Decimal:this]
       mov      qword ptr [rbp-0x60], rax
       mov      qword ptr [rbp-0x58], rdx
       mov      rdi, gword ptr [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_Quantity():int:this]
       mov      edi, eax
       call     [System.Decimal:op_Implicit(int):System.Decimal]
       mov      qword ptr [rbp-0x80], rax
       mov      qword ptr [rbp-0x78], rdx
       mov      rdi, qword ptr [rbp-0x60]
       mov      rsi, qword ptr [rbp-0x58]
       mov      rdx, qword ptr [rbp-0x80]
       mov      rcx, qword ptr [rbp-0x78]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x90], rax
       mov      qword ptr [rbp-0x88], rdx
       mov      rdi, qword ptr [rbp-0x70]
       mov      rsi, qword ptr [rbp-0x68]
       mov      rdx, qword ptr [rbp-0x90]
       mov      rcx, qword ptr [rbp-0x88]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA0], rax
       mov      qword ptr [rbp-0x98], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xA0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x01A8
       mov      edi, dword ptr [rbp-0xC8]
       dec      edi
       mov      dword ptr [rbp-0xC8], edi
       cmp      dword ptr [rbp-0xC8], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01BF
       lea      rdi, [rbp-0xC8]
       mov      esi, 53
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01D0
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rdi
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x78E653AC8F78
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rdi
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x78E6528E0030
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x021B
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0223
       nop      
 
G_M000_IG10:                ;; offset=0x0224
       mov      rdi, 0x78E653AC9194
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x023B
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0244
       push     rbp
       sub      rsp, 16
       vzeroupper 
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xF0]
 
G_M000_IG13:                ;; offset=0x025A
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG14
       mov      rdi, 0x78E653AC9080
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rdi
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x78E653AC9088
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rdi
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x78E6528E0040
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02B3
       mov      rdi, 0x78E653AC9190
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02C3
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 713

; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 240
       vzeroupper 
       lea      rbp, [rsp+0xF0]
       xor      eax, eax
       mov      qword ptr [rbp-0xE8], rax
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0xE0], xmm8
       vmovdqa  xmmword ptr [rbp-0xD0], xmm8
       mov      rax, -144
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0xF0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x005E
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rdi, gword ptr [rbp-0x30]
       mov      gword ptr [rbp-0xA8], rdi
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, 0x78E653AC8D60
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rdi
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x78E6528E0058
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xC8], 0x3E8
 
G_M000_IG03:                ;; offset=0x00B8
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00BD
       mov      rdi, 0x78E653AC8E68
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rdi
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x78E653AC8E70
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rdi
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x78E6528E0068
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      gword ptr [rbp-0x50], rax
       vmovups  xmm0, xmmword ptr [rbp-0x40]
       vmovups  xmmword ptr [rbp-0x70], xmm0
       mov      rdi, gword ptr [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_UnitPrice():System.Decimal:this]
       mov      qword ptr [rbp-0x60], rax
       mov      qword ptr [rbp-0x58], rdx
       mov      rdi, gword ptr [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.OrderLine:get_Quantity():int:this]
       mov      edi, eax
       call     [System.Decimal:op_Implicit(int):System.Decimal]
       mov      qword ptr [rbp-0x80], rax
       mov      qword ptr [rbp-0x78], rdx
       mov      rdi, qword ptr [rbp-0x60]
       mov      rsi, qword ptr [rbp-0x58]
       mov      rdx, qword ptr [rbp-0x80]
       mov      rcx, qword ptr [rbp-0x78]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x90], rax
       mov      qword ptr [rbp-0x88], rdx
       mov      rdi, qword ptr [rbp-0x70]
       mov      rsi, qword ptr [rbp-0x68]
       mov      rdx, qword ptr [rbp-0x90]
       mov      rcx, qword ptr [rbp-0x88]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA0], rax
       mov      qword ptr [rbp-0x98], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xA0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x01A8
       mov      edi, dword ptr [rbp-0xC8]
       dec      edi
       mov      dword ptr [rbp-0xC8], edi
       cmp      dword ptr [rbp-0xC8], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01BF
       lea      rdi, [rbp-0xC8]
       mov      esi, 53
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01D0
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rdi
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x78E653AC8F78
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rdi
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x78E6528E0060
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x021B
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0223
       nop      
 
G_M000_IG10:                ;; offset=0x0224
       mov      rdi, 0x78E653AC9194
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x023B
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0244
       push     rbp
       sub      rsp, 16
       vzeroupper 
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xF0]
 
G_M000_IG13:                ;; offset=0x025A
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG14
       mov      rdi, 0x78E653AC9080
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rdi
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x78E653AC9088
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rdi
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x78E6528E0070
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02B3
       mov      rdi, 0x78E653AC9190
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02C3
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 713

; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 60016
; 3 inlinees with PGO data; 10 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 104
       lea      rbp, [rsp+0x90]
       xor      eax, eax
       mov      qword ptr [rbp-0x38], rax
       mov      qword ptr [rbp-0x30], rax
       mov      qword ptr [rbp-0x90], rsp
 
G_M000_IG02:                ;; offset=0x0027
       xor      ebx, ebx
       xor      r15d, r15d
       xor      r14d, r14d
       mov      r11, 0x78E6528E0078
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x80], rax
 
G_M000_IG03:                ;; offset=0x0040
       test     rax, rax
       je       G_M000_IG20
       mov      r13, qword ptr [rax]
       mov      r12, 0x78E653AC9760
       cmp      r13, r12
       jne      G_M000_IG20
       jmp      G_M000_IG08
 
G_M000_IG04:                ;; offset=0x0064
       mov      r9, rax
       mov      r10d, dword ptr [r9+0x08]
       cmp      r10d, dword ptr [r9+0x0C]
       jae      G_M000_IG27
       mov      rax, gword ptr [rbp-0x80]
       mov      r11, gword ptr [r9+0x10]
       cmp      r10d, dword ptr [r11+0x08]
       jae      G_M000_IG11
       mov      edi, r10d
       mov      rsi, gword ptr [r11+8*rdi+0x10]
 
G_M000_IG05:                ;; offset=0x008F
       mov      edi, dword ptr [rsi+0x18]
       mov      ecx, dword ptr [rsi+0x1C]
       mov      rdx, qword ptr [rsi+0x20]
       mov      r8d, dword ptr [rsi+0x10]
       test     r8d, r8d
       jl       G_M000_IG13
 
G_M000_IG06:                ;; offset=0x00A6
       xor      r9d, r9d
 
G_M000_IG07:                ;; offset=0x00A9
       mov      r8d, r8d
       mov      dword ptr [rbp-0x48], edi
       mov      dword ptr [rbp-0x44], ecx
       mov      qword ptr [rbp-0x40], rdx
       mov      dword ptr [rbp-0x58], r9d
       xor      edi, edi
       mov      dword ptr [rbp-0x54], edi
       mov      qword ptr [rbp-0x50], r8
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      eax, dword ptr [rbp-0x48]
       mov      ecx, dword ptr [rbp-0x44]
       mov      r8, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], ebx
       mov      dword ptr [rbp-0x64], r15d
       mov      qword ptr [rbp-0x60], r14
       mov      dword ptr [rbp-0x78], eax
       mov      dword ptr [rbp-0x74], ecx
       mov      qword ptr [rbp-0x70], r8
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      ebx, dword ptr [rbp-0x68]
       mov      r15d, dword ptr [rbp-0x64]
       mov      r14, qword ptr [rbp-0x60]
       mov      rax, gword ptr [rbp-0x80]
 
G_M000_IG08:                ;; offset=0x010F
       cmp      r13, r12
       jne      SHORT G_M000_IG14
 
G_M000_IG09:                ;; offset=0x0114
       mov      rcx, rax
       mov      edx, dword ptr [rcx+0x08]
       inc      edx
       mov      r8d, dword ptr [rcx+0x0C]
       cmp      edx, r8d
       jae      SHORT G_M000_IG12
 
G_M000_IG10:                ;; offset=0x0125
       mov      dword ptr [rcx+0x08], edx
       jmp      G_M000_IG04
 
G_M000_IG11:                ;; offset=0x012D
       call     CORINFO_HELP_RNGCHKFAIL
 
G_M000_IG12:                ;; offset=0x0132
       mov      dword ptr [rcx+0x08], r8d
       jmp      G_M000_IG30
 
G_M000_IG13:                ;; offset=0x013B
       mov      r9d, 0xFFFFFFFF80000000
       neg      r8d
       jmp      G_M000_IG07
 
G_M000_IG14:                ;; offset=0x0149
       mov      rdi, rax
       mov      r11, 0x78E6528E0080
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG28
 
G_M000_IG15:                ;; offset=0x0161
       mov      rax, gword ptr [rbp-0x80]
       jmp      G_M000_IG30
 
G_M000_IG16:                ;; offset=0x016A
       mov      r9, rax
       mov      r10d, dword ptr [r9+0x08]
       cmp      r10d, dword ptr [r9+0x0C]
       jae      G_M000_IG27
       mov      rax, gword ptr [rbp-0x80]
       mov      r11, gword ptr [r9+0x10]
       cmp      r10d, dword ptr [r11+0x08]
       jae      SHORT G_M000_IG11
       mov      edi, r10d
       mov      rsi, gword ptr [r11+8*rdi+0x10]
 
G_M000_IG17:                ;; offset=0x0191
       mov      edi, dword ptr [rsi+0x18]
       mov      ecx, dword ptr [rsi+0x1C]
       mov      rdx, qword ptr [rsi+0x20]
       mov      r8d, dword ptr [rsi+0x10]
       test     r8d, r8d
       jl       G_M000_IG25
 
G_M000_IG18:                ;; offset=0x01A8
       xor      r9d, r9d
 
G_M000_IG19:                ;; offset=0x01AB
       mov      r8d, r8d
       mov      dword ptr [rbp-0x48], edi
       mov      dword ptr [rbp-0x44], ecx
       mov      qword ptr [rbp-0x40], rdx
       mov      dword ptr [rbp-0x58], r9d
       xor      edi, edi
       mov      dword ptr [rbp-0x54], edi
       mov      qword ptr [rbp-0x50], r8
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      eax, dword ptr [rbp-0x48]
       mov      ecx, dword ptr [rbp-0x44]
       mov      r8, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], ebx
       mov      dword ptr [rbp-0x64], r15d
       mov      qword ptr [rbp-0x60], r14
       mov      dword ptr [rbp-0x78], eax
       mov      dword ptr [rbp-0x74], ecx
       mov      qword ptr [rbp-0x70], r8
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      ebx, dword ptr [rbp-0x68]
       mov      r15d, dword ptr [rbp-0x64]
       mov      r14, qword ptr [rbp-0x60]
       mov      rax, gword ptr [rbp-0x80]
 
G_M000_IG20:                ;; offset=0x0211
       mov      r13, qword ptr [rax]
       mov      r12, 0x78E653AC9760
       cmp      r13, r12
       jne      SHORT G_M000_IG23
 
G_M000_IG21:                ;; offset=0x0223
       mov      rcx, rax
       mov      edx, dword ptr [rcx+0x08]
       inc      edx
       mov      r8d, dword ptr [rcx+0x0C]
       cmp      edx, r8d
       jae      SHORT G_M000_IG26
 
G_M000_IG22:                ;; offset=0x0234
       mov      dword ptr [rcx+0x08], edx
       jmp      G_M000_IG16
 
G_M000_IG23:                ;; offset=0x023C
       mov      rdi, rax
       mov      r11, 0x78E6528E0080
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      SHORT G_M000_IG29
 
G_M000_IG24:                ;; offset=0x0250
       mov      rax, gword ptr [rbp-0x80]
       jmp      SHORT G_M000_IG30
 
G_M000_IG25:                ;; offset=0x0256
       mov      r9d, 0xFFFFFFFF80000000
       neg      r8d
       jmp      G_M000_IG19
 
G_M000_IG26:                ;; offset=0x0264
       mov      dword ptr [rcx+0x08], r8d
       jmp      SHORT G_M000_IG30
 
G_M000_IG27:                ;; offset=0x026A
       mov      edi, dword ptr [r9+0x08]
       call     [System.ThrowHelper:ThrowInvalidOperationException_EnumCurrent(int)]
       int3     
 
G_M000_IG28:                ;; offset=0x0275
       mov      rax, gword ptr [rbp-0x80]
       mov      rdi, rax
       mov      r11, 0x78E6528E0088
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rsi, rax
       mov      rax, gword ptr [rbp-0x80]
       jmp      G_M000_IG05
 
G_M000_IG29:                ;; offset=0x0295
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x78E6528E0088
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rsi, rax
       mov      rax, gword ptr [rbp-0x80]
       jmp      G_M000_IG17
 
G_M000_IG30:                ;; offset=0x02B2
       cmp      r13, r12
       jne      SHORT G_M000_IG33
 
G_M000_IG31:                ;; offset=0x02B7
       mov      dword ptr [rbp-0x38], ebx
       mov      dword ptr [rbp-0x34], r15d
       mov      qword ptr [rbp-0x30], r14
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG32:                ;; offset=0x02CA
       add      rsp, 104
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG33:                ;; offset=0x02D9
       mov      rdi, rax
       mov      r11, 0x78E6528E0090
       call     [r11]System.IDisposable:Dispose():this
       jmp      SHORT G_M000_IG31
 
G_M000_IG34:                ;; offset=0x02EB
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       push     rax
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x90]
 
G_M000_IG35:                ;; offset=0x0304
       cmp      gword ptr [rbp-0x80], 0
       je       SHORT G_M000_IG36
       mov      rax, gword ptr [rbp-0x80]
       mov      r13, qword ptr [rax]
       mov      r12, 0x78E653AC9760
       cmp      r13, r12
       je       SHORT G_M000_IG36
       mov      rdi, rax
       mov      r11, 0x78E6528E0090
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG36:                ;; offset=0x0331
       nop      
 
G_M000_IG37:                ;; offset=0x0332
       add      rsp, 8
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
; Total bytes of code 833

