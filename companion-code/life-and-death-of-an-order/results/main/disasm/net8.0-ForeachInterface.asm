; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 256
       vzeroupper 
       lea      rbp, [rsp+0x100]
       vxorps   xmm8, xmm8, xmm8
       mov      rax, -192
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0x100], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0045
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x58], rax
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rdi, gword ptr [rbp-0x58]
       mov      gword ptr [rbp-0xB0], rdi
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x724E0A423D28
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rdi
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x724E09240020
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xD0], 0x3E8
 
G_M000_IG03:                ;; offset=0x00AF
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00B4
       mov      rdi, 0x724E0A423E30
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rdi
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x724E0A423E38
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rdi
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x724E09240030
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
       mov      rdi, qword ptr [rbp-0x68]
       mov      rsi, qword ptr [rbp-0x60]
       mov      rdx, qword ptr [rbp-0x88]
       mov      rcx, qword ptr [rbp-0x80]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x98], rax
       mov      qword ptr [rbp-0x90], rdx
       mov      rdi, qword ptr [rbp-0x78]
       mov      rsi, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x98]
       mov      rcx, qword ptr [rbp-0x90]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA8], rax
       mov      qword ptr [rbp-0xA0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xA8]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x01A5
       mov      edi, dword ptr [rbp-0xD0]
       dec      edi
       mov      dword ptr [rbp-0xD0], edi
       cmp      dword ptr [rbp-0xD0], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01BC
       lea      rdi, [rbp-0xD0]
       mov      esi, 58
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01CD
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rdi
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x724E0A423F40
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rdi
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x724E09240028
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0218
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0220
       nop      
 
G_M000_IG10:                ;; offset=0x0221
       mov      rdi, 0x724E0A42415C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x0238
       add      rsp, 256
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0241
       push     rbp
       sub      rsp, 16
       vzeroupper 
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x100]
 
G_M000_IG13:                ;; offset=0x0257
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG14
       mov      rdi, 0x724E0A424048
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC8], rdi
       mov      rdi, gword ptr [rbp-0xC8]
       mov      rsi, 0x724E0A424050
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xC8]
       mov      gword ptr [rbp-0xF0], rdi
       mov      rdi, gword ptr [rbp-0xF0]
       mov      r11, 0x724E09240038
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02B0
       mov      rdi, 0x724E0A424158
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02C0
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 710

; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 256
       vzeroupper 
       lea      rbp, [rsp+0x100]
       vxorps   xmm8, xmm8, xmm8
       mov      rax, -192
       vmovdqa  xmmword ptr [rbp+rax-0x30], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x20], xmm8
       vmovdqa  xmmword ptr [rbp+rax-0x10], xmm8
       add      rax, 48
       jne      SHORT  -5 instr
       mov      qword ptr [rbp-0x100], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0045
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.Order:get_Lines():System.Collections.Generic.List`1[OrderLife.OrderLine]:this]
       mov      gword ptr [rbp-0x58], rax
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rdi, gword ptr [rbp-0x58]
       mov      gword ptr [rbp-0xB0], rdi
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x724E0A423D28
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rdi
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x724E09240050
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xD0], 0x3E8
 
G_M000_IG03:                ;; offset=0x00AF
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00B4
       mov      rdi, 0x724E0A423E30
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rdi
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x724E0A423E38
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rdi
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x724E09240060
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
       mov      rdi, qword ptr [rbp-0x68]
       mov      rsi, qword ptr [rbp-0x60]
       mov      rdx, qword ptr [rbp-0x88]
       mov      rcx, qword ptr [rbp-0x80]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x98], rax
       mov      qword ptr [rbp-0x90], rdx
       mov      rdi, qword ptr [rbp-0x78]
       mov      rsi, qword ptr [rbp-0x70]
       mov      rdx, qword ptr [rbp-0x98]
       mov      rcx, qword ptr [rbp-0x90]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA8], rax
       mov      qword ptr [rbp-0xA0], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xA8]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x01A5
       mov      edi, dword ptr [rbp-0xD0]
       dec      edi
       mov      dword ptr [rbp-0xD0], edi
       cmp      dword ptr [rbp-0xD0], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01BC
       lea      rdi, [rbp-0xD0]
       mov      esi, 58
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01CD
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rdi
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x724E0A423F40
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rdi
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x724E09240058
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0218
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0220
       nop      
 
G_M000_IG10:                ;; offset=0x0221
       mov      rdi, 0x724E0A42415C
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x0238
       add      rsp, 256
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0241
       push     rbp
       sub      rsp, 16
       vzeroupper 
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x100]
 
G_M000_IG13:                ;; offset=0x0257
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG14
       mov      rdi, 0x724E0A424048
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC8], rdi
       mov      rdi, gword ptr [rbp-0xC8]
       mov      rsi, 0x724E0A424050
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xC8]
       mov      gword ptr [rbp-0xF0], rdi
       mov      rdi, gword ptr [rbp-0xF0]
       mov      r11, 0x724E09240068
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02B0
       mov      rdi, 0x724E0A424158
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02C0
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 710

; Assembly listing for method OrderLife.Variants:ForeachInterface(OrderLife.Order):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 74768
; 4 inlinees with PGO data; 15 single block inlinees; 0 inlinees without PGO data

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
       mov      rdi, gword ptr [rdi+0x10]
       mov      rbx, rdi
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      rdi, 0x724E0A24B540
       cmp      qword ptr [rbx], rdi
       jne      G_M000_IG38
       cmp      dword ptr [rbx+0x10], 0
       je       G_M000_IG37
       mov      r12, 0x724E0A4247B0
       mov      rdi, r12
       call     CORINFO_HELP_NEWSFAST
       mov      r12, rax
       mov      rsi, rbx
       mov      ebx, dword ptr [rsi+0x14]
       lea      rdi, bword ptr [r12+0x08]
       call     CORINFO_HELP_ASSIGN_REF
       xor      rdi, rdi
       mov      gword ptr [r12+0x10], rdi
 
G_M000_IG03:                ;; offset=0x0080
       mov      dword ptr [r12+0x18], edi
       mov      dword ptr [r12+0x1C], ebx
 
G_M000_IG04:                ;; offset=0x008A
       mov      rdi, r12
 
G_M000_IG05:                ;; offset=0x008D
       mov      gword ptr [rbp-0x80], rdi
 
G_M000_IG06:                ;; offset=0x0091
       test     rdi, rdi
       je       G_M000_IG24
       mov      rbx, qword ptr [rdi]
       mov      r12, 0x724E0A4247B0
       cmp      rbx, r12
       jne      G_M000_IG24
       jmp      G_M000_IG11
 
G_M000_IG07:                ;; offset=0x00B5
       mov      rdi, gword ptr [rbp-0x80]
       mov      rcx, gword ptr [rdi+0x10]
 
G_M000_IG08:                ;; offset=0x00BD
       mov      edx, dword ptr [rcx+0x18]
       mov      r8d, dword ptr [rcx+0x1C]
       mov      r9, qword ptr [rcx+0x20]
       mov      r10d, dword ptr [rcx+0x10]
       test     r10d, r10d
       jl       G_M000_IG17
 
G_M000_IG09:                ;; offset=0x00D5
       xor      r11d, r11d
 
G_M000_IG10:                ;; offset=0x00D8
       mov      esi, r10d
       mov      dword ptr [rbp-0x48], edx
       mov      dword ptr [rbp-0x44], r8d
       mov      qword ptr [rbp-0x40], r9
       mov      dword ptr [rbp-0x58], r11d
       xor      eax, eax
       mov      dword ptr [rbp-0x54], eax
       mov      qword ptr [rbp-0x50], rsi
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      eax, dword ptr [rbp-0x48]
       mov      ecx, dword ptr [rbp-0x44]
       mov      r8, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], r15d
       mov      dword ptr [rbp-0x64], r14d
       mov      qword ptr [rbp-0x60], r13
       mov      dword ptr [rbp-0x78], eax
       mov      dword ptr [rbp-0x74], ecx
       mov      qword ptr [rbp-0x70], r8
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0x68]
       mov      r14d, dword ptr [rbp-0x64]
       mov      r13, qword ptr [rbp-0x60]
       mov      rdi, gword ptr [rbp-0x80]
 
G_M000_IG11:                ;; offset=0x0141
       cmp      rbx, r12
       jne      SHORT G_M000_IG15
       lea      rax, bword ptr [rdi+0x08]
       mov      rcx, gword ptr [rax]
       mov      esi, dword ptr [rax+0x14]
       cmp      esi, dword ptr [rcx+0x14]
       jne      SHORT G_M000_IG18
 
G_M000_IG12:                ;; offset=0x0155
       mov      edx, dword ptr [rax+0x10]
       cmp      edx, dword ptr [rcx+0x10]
       jae      SHORT G_M000_IG19
 
G_M000_IG13:                ;; offset=0x015D
       mov      bword ptr [rbp-0x88], rax
       lea      rdi, bword ptr [rax+0x08]
       mov      r8, gword ptr [rcx+0x08]
       cmp      edx, dword ptr [r8+0x08]
       jae      SHORT G_M000_IG14
       mov      esi, edx
       mov      rsi, gword ptr [r8+8*rsi+0x10]
       call     CORINFO_HELP_CHECKED_ASSIGN_REF
       mov      rax, bword ptr [rbp-0x88]
       inc      dword ptr [rax+0x10]
       jmp      G_M000_IG07
 
G_M000_IG14:                ;; offset=0x018D
       call     CORINFO_HELP_RNGCHKFAIL
 
G_M000_IG15:                ;; offset=0x0192
       mov      r11, 0x724E09240078
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG30
 
G_M000_IG16:                ;; offset=0x01A7
       jmp      G_M000_IG34
 
G_M000_IG17:                ;; offset=0x01AC
       mov      r11d, 0xFFFFFFFF80000000
       neg      r10d
       jmp      G_M000_IG10
 
G_M000_IG18:                ;; offset=0x01BA
       mov      r11d, dword ptr [rax+0x14]
       mov      rcx, gword ptr [rax]
       cmp      r11d, dword ptr [rcx+0x14]
       jne      G_M000_IG29
 
G_M000_IG19:                ;; offset=0x01CB
       mov      r11, gword ptr [rax]
       mov      r11d, dword ptr [r11+0x10]
       inc      r11d
       mov      dword ptr [rax+0x10], r11d
       xor      r11, r11
       mov      gword ptr [rax+0x08], r11
       jmp      G_M000_IG34
 
G_M000_IG20:                ;; offset=0x01E5
       mov      rdi, gword ptr [rbp-0x80]
       mov      rcx, gword ptr [rdi+0x10]
 
G_M000_IG21:                ;; offset=0x01ED
       mov      edx, dword ptr [rcx+0x18]
       mov      r8d, dword ptr [rcx+0x1C]
       mov      r9, qword ptr [rcx+0x20]
       mov      r10d, dword ptr [rcx+0x10]
       test     r10d, r10d
       jl       G_M000_IG31
 
G_M000_IG22:                ;; offset=0x0205
       xor      r11d, r11d
 
G_M000_IG23:                ;; offset=0x0208
       mov      esi, r10d
       mov      dword ptr [rbp-0x48], edx
       mov      dword ptr [rbp-0x44], r8d
       mov      qword ptr [rbp-0x40], r9
       mov      dword ptr [rbp-0x58], r11d
       xor      eax, eax
       mov      dword ptr [rbp-0x54], eax
       mov      qword ptr [rbp-0x50], rsi
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      eax, dword ptr [rbp-0x48]
       mov      ecx, dword ptr [rbp-0x44]
       mov      r8, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], r15d
       mov      dword ptr [rbp-0x64], r14d
       mov      qword ptr [rbp-0x60], r13
       mov      dword ptr [rbp-0x78], eax
       mov      dword ptr [rbp-0x74], ecx
       mov      qword ptr [rbp-0x70], r8
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0x68]
       mov      r14d, dword ptr [rbp-0x64]
       mov      r13, qword ptr [rbp-0x60]
       mov      rdi, gword ptr [rbp-0x80]
 
G_M000_IG24:                ;; offset=0x0271
       mov      rbx, qword ptr [rdi]
       mov      r12, 0x724E0A4247B0
       cmp      rbx, r12
       jne      SHORT G_M000_IG27
       lea      rax, bword ptr [rdi+0x08]
       mov      rcx, gword ptr [rax]
       mov      esi, dword ptr [rax+0x14]
       cmp      esi, dword ptr [rcx+0x14]
       jne      G_M000_IG32
 
G_M000_IG25:                ;; offset=0x0296
       mov      edx, dword ptr [rax+0x10]
       cmp      edx, dword ptr [rcx+0x10]
       jae      G_M000_IG33
 
G_M000_IG26:                ;; offset=0x02A2
       mov      bword ptr [rbp-0x88], rax
       lea      rdi, bword ptr [rax+0x08]
       mov      r8, gword ptr [rcx+0x08]
       cmp      edx, dword ptr [r8+0x08]
       jae      G_M000_IG14
       mov      esi, edx
       mov      rsi, gword ptr [r8+8*rsi+0x10]
       call     CORINFO_HELP_CHECKED_ASSIGN_REF
       mov      rbx, bword ptr [rbp-0x88]
       inc      dword ptr [rbx+0x10]
       jmp      G_M000_IG20
 
G_M000_IG27:                ;; offset=0x02D6
       mov      r11, 0x724E09240078
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       je       SHORT G_M000_IG34
 
G_M000_IG28:                ;; offset=0x02E7
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x724E09240080
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rcx, rax
       jmp      G_M000_IG21
 
G_M000_IG29:                ;; offset=0x0300
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG30:                ;; offset=0x0307
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x724E09240080
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rcx, rax
       jmp      G_M000_IG08
 
G_M000_IG31:                ;; offset=0x0320
       mov      r11d, 0xFFFFFFFF80000000
       neg      r10d
       jmp      G_M000_IG23
 
G_M000_IG32:                ;; offset=0x032E
       mov      r11d, dword ptr [rax+0x14]
       mov      rcx, gword ptr [rax]
       cmp      r11d, dword ptr [rcx+0x14]
       jne      SHORT G_M000_IG29
 
G_M000_IG33:                ;; offset=0x033B
       mov      r11, gword ptr [rax]
       mov      r11d, dword ptr [r11+0x10]
       inc      r11d
       mov      dword ptr [rax+0x10], r11d
       xor      r11, r11
       mov      gword ptr [rax+0x08], r11
 
G_M000_IG34:                ;; offset=0x0350
       cmp      rbx, r12
       jne      SHORT G_M000_IG39
 
G_M000_IG35:                ;; offset=0x0355
       mov      dword ptr [rbp-0x38], r15d
       mov      dword ptr [rbp-0x34], r14d
       mov      qword ptr [rbp-0x30], r13
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG36:                ;; offset=0x0369
       add      rsp, 104
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG37:                ;; offset=0x0378
       mov      rdi, 0x724E09F44D28
       mov      esi, 11
       call     CORINFO_HELP_CLASSINIT_SHARED_DYNAMICCLASS
       mov      rdi, 0x724A34001ED8
       mov      r12, gword ptr [rdi]
       jmp      G_M000_IG04
 
G_M000_IG38:                ;; offset=0x039E
       mov      rdi, rbx
       mov      r11, 0x724E09240070
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      rdi, rax
       jmp      G_M000_IG05
 
G_M000_IG39:                ;; offset=0x03B6
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x724E09240088
       call     [r11]System.IDisposable:Dispose():this
       jmp      SHORT G_M000_IG35
 
G_M000_IG40:                ;; offset=0x03C9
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
 
G_M000_IG41:                ;; offset=0x03E2
       cmp      gword ptr [rbp-0x80], 0
       je       SHORT G_M000_IG42
       mov      rdi, gword ptr [rbp-0x80]
       mov      rbx, qword ptr [rdi]
       mov      r12, 0x724E0A4247B0
       cmp      rbx, r12
       je       SHORT G_M000_IG42
       mov      r11, 0x724E09240088
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG42:                ;; offset=0x040C
       nop      
 
G_M000_IG43:                ;; offset=0x040D
       add      rsp, 8
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
; Total bytes of code 1052

