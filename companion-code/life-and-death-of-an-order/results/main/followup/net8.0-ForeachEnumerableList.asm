; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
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
       mov      rsi, 0x704911FB8D60
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rdi
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x704910DD0028
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xC8], 0x3E8
 
G_M000_IG03:                ;; offset=0x00B8
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00BD
       mov      rdi, 0x704911FB8E68
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rdi
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x704911FB8E70
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rdi
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x704910DD0038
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
       mov      rsi, 0x704911FB8F78
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rdi
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x704910DD0030
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x021B
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0223
       nop      
 
G_M000_IG10:                ;; offset=0x0224
       mov      rdi, 0x704911FB9194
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
       mov      rdi, 0x704911FB9080
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rdi
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x704911FB9088
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rdi
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x704910DD0040
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02B3
       mov      rdi, 0x704911FB9190
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02C3
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 713

; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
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
       mov      rsi, 0x704911FB8D60
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rdi
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x704910DD0058
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xC8], 0x3E8
 
G_M000_IG03:                ;; offset=0x00B8
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00BD
       mov      rdi, 0x704911FB8E68
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rdi
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x704911FB8E70
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rdi
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x704910DD0068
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
       mov      rsi, 0x704911FB8F78
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rdi
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x704910DD0060
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x021B
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x0223
       nop      
 
G_M000_IG10:                ;; offset=0x0224
       mov      rdi, 0x704911FB9194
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
       mov      rdi, 0x704911FB9080
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rdi, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rdi
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x704911FB9088
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rdi, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rdi
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x704910DD0070
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02B3
       mov      rdi, 0x704911FB9190
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02C3
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 713

; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 68512
; 4 inlinees with PGO data; 14 single block inlinees; 0 inlinees without PGO data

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
       mov      rax, 0x704911DDB5D8
       cmp      qword ptr [rdi], rax
       jne      G_M000_IG38
       mov      r13, rdi
       cmp      dword ptr [r13+0x10], 0
       je       G_M000_IG37
       mov      r12, 0x704911FB9278
       mov      rdi, r12
       call     CORINFO_HELP_NEWSFAST
       mov      r12, rax
       mov      rsi, r13
       mov      r13d, dword ptr [rsi+0x14]
       lea      rdi, bword ptr [r12+0x08]
       call     CORINFO_HELP_ASSIGN_REF
       xor      rdi, rdi
       mov      gword ptr [r12+0x10], rdi
 
G_M000_IG03:                ;; offset=0x007D
       mov      dword ptr [r12+0x18], edi
       mov      dword ptr [r12+0x1C], r13d
 
G_M000_IG04:                ;; offset=0x0087
       mov      rdi, r12
 
G_M000_IG05:                ;; offset=0x008A
       mov      gword ptr [rbp-0x80], rdi
 
G_M000_IG06:                ;; offset=0x008E
       test     rdi, rdi
       je       G_M000_IG24
       mov      r13, qword ptr [rdi]
       mov      r12, 0x704911FB9278
       cmp      r13, r12
       jne      G_M000_IG24
       jmp      G_M000_IG11
 
G_M000_IG07:                ;; offset=0x00B2
       mov      rdi, gword ptr [rbp-0x80]
       mov      rcx, gword ptr [rdi+0x10]
 
G_M000_IG08:                ;; offset=0x00BA
       mov      edx, dword ptr [rcx+0x18]
       mov      r8d, dword ptr [rcx+0x1C]
       mov      r9, qword ptr [rcx+0x20]
       mov      r10d, dword ptr [rcx+0x10]
       test     r10d, r10d
       jl       G_M000_IG17
 
G_M000_IG09:                ;; offset=0x00D2
       xor      r11d, r11d
 
G_M000_IG10:                ;; offset=0x00D5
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
       mov      rdi, gword ptr [rbp-0x80]
 
G_M000_IG11:                ;; offset=0x013C
       cmp      r13, r12
       jne      SHORT G_M000_IG15
       lea      rax, bword ptr [rdi+0x08]
       mov      rcx, gword ptr [rax]
       mov      esi, dword ptr [rax+0x14]
       cmp      esi, dword ptr [rcx+0x14]
       jne      SHORT G_M000_IG18
 
G_M000_IG12:                ;; offset=0x0150
       mov      edx, dword ptr [rax+0x10]
       cmp      edx, dword ptr [rcx+0x10]
       jae      SHORT G_M000_IG19
 
G_M000_IG13:                ;; offset=0x0158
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
 
G_M000_IG14:                ;; offset=0x0188
       call     CORINFO_HELP_RNGCHKFAIL
 
G_M000_IG15:                ;; offset=0x018D
       mov      r11, 0x704910DD0080
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG30
 
G_M000_IG16:                ;; offset=0x01A2
       jmp      G_M000_IG34
 
G_M000_IG17:                ;; offset=0x01A7
       mov      r11d, 0xFFFFFFFF80000000
       neg      r10d
       jmp      G_M000_IG10
 
G_M000_IG18:                ;; offset=0x01B5
       mov      r11d, dword ptr [rax+0x14]
       mov      rcx, gword ptr [rax]
       cmp      r11d, dword ptr [rcx+0x14]
       jne      G_M000_IG29
 
G_M000_IG19:                ;; offset=0x01C6
       mov      r11, gword ptr [rax]
       mov      r11d, dword ptr [r11+0x10]
       inc      r11d
       mov      dword ptr [rax+0x10], r11d
       xor      r11, r11
       mov      gword ptr [rax+0x08], r11
       jmp      G_M000_IG34
 
G_M000_IG20:                ;; offset=0x01E0
       mov      rdi, gword ptr [rbp-0x80]
       mov      rcx, gword ptr [rdi+0x10]
 
G_M000_IG21:                ;; offset=0x01E8
       mov      edx, dword ptr [rcx+0x18]
       mov      r8d, dword ptr [rcx+0x1C]
       mov      r9, qword ptr [rcx+0x20]
       mov      r10d, dword ptr [rcx+0x10]
       test     r10d, r10d
       jl       G_M000_IG31
 
G_M000_IG22:                ;; offset=0x0200
       xor      r11d, r11d
 
G_M000_IG23:                ;; offset=0x0203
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
       mov      rdi, gword ptr [rbp-0x80]
 
G_M000_IG24:                ;; offset=0x026A
       mov      r13, qword ptr [rdi]
       mov      r12, 0x704911FB9278
       cmp      r13, r12
       jne      SHORT G_M000_IG27
       lea      rax, bword ptr [rdi+0x08]
       mov      rcx, gword ptr [rax]
       mov      esi, dword ptr [rax+0x14]
       cmp      esi, dword ptr [rcx+0x14]
       jne      G_M000_IG32
 
G_M000_IG25:                ;; offset=0x028F
       mov      edx, dword ptr [rax+0x10]
       cmp      edx, dword ptr [rcx+0x10]
       jae      G_M000_IG33
 
G_M000_IG26:                ;; offset=0x029B
       mov      bword ptr [rbp-0x88], rax
       lea      rdi, bword ptr [rax+0x08]
       mov      r8, gword ptr [rcx+0x08]
       cmp      edx, dword ptr [r8+0x08]
       jae      G_M000_IG14
       mov      esi, edx
       mov      rsi, gword ptr [r8+8*rsi+0x10]
       call     CORINFO_HELP_CHECKED_ASSIGN_REF
       mov      r13, bword ptr [rbp-0x88]
       inc      dword ptr [r13+0x10]
       jmp      G_M000_IG20
 
G_M000_IG27:                ;; offset=0x02D0
       mov      r11, 0x704910DD0080
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       je       SHORT G_M000_IG34
 
G_M000_IG28:                ;; offset=0x02E1
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x704910DD0088
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rcx, rax
       jmp      G_M000_IG21
 
G_M000_IG29:                ;; offset=0x02FA
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG30:                ;; offset=0x0301
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x704910DD0088
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rcx, rax
       jmp      G_M000_IG08
 
G_M000_IG31:                ;; offset=0x031A
       mov      r11d, 0xFFFFFFFF80000000
       neg      r10d
       jmp      G_M000_IG23
 
G_M000_IG32:                ;; offset=0x0328
       mov      r11d, dword ptr [rax+0x14]
       mov      rcx, gword ptr [rax]
       cmp      r11d, dword ptr [rcx+0x14]
       jne      SHORT G_M000_IG29
 
G_M000_IG33:                ;; offset=0x0335
       mov      r11, gword ptr [rax]
       mov      r11d, dword ptr [r11+0x10]
       inc      r11d
       mov      dword ptr [rax+0x10], r11d
       xor      r11, r11
       mov      gword ptr [rax+0x08], r11
 
G_M000_IG34:                ;; offset=0x034A
       cmp      r13, r12
       jne      SHORT G_M000_IG39
 
G_M000_IG35:                ;; offset=0x034F
       mov      dword ptr [rbp-0x38], ebx
       mov      dword ptr [rbp-0x34], r15d
       mov      qword ptr [rbp-0x30], r14
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG36:                ;; offset=0x0362
       add      rsp, 104
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG37:                ;; offset=0x0371
       mov      rdi, 0x704911AD4D28
       mov      esi, 12
       call     CORINFO_HELP_CLASSINIT_SHARED_DYNAMICCLASS
       mov      rdi, 0x70453C001EF8
       mov      r12, gword ptr [rdi]
       jmp      G_M000_IG04
 
G_M000_IG38:                ;; offset=0x0397
       mov      r11, 0x704910DD0078
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      rdi, rax
       jmp      G_M000_IG05
 
G_M000_IG39:                ;; offset=0x03AC
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x704910DD0090
       call     [r11]System.IDisposable:Dispose():this
       jmp      SHORT G_M000_IG35
 
G_M000_IG40:                ;; offset=0x03BF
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
 
G_M000_IG41:                ;; offset=0x03D8
       cmp      gword ptr [rbp-0x80], 0
       je       SHORT G_M000_IG42
       mov      rdi, gword ptr [rbp-0x80]
       mov      r13, qword ptr [rdi]
       mov      r12, 0x704911FB9278
       cmp      r13, r12
       je       SHORT G_M000_IG42
       mov      r11, 0x704910DD0090
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG42:                ;; offset=0x0402
       nop      
 
G_M000_IG43:                ;; offset=0x0403
       add      rsp, 8
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
; Total bytes of code 1042

