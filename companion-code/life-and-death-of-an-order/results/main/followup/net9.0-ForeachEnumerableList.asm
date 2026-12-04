; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 240
       lea      rbp, [rsp+0xF0]
       xor      eax, eax
       mov      qword ptr [rbp-0xE8], rax
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xE0], ymm8
       vmovdqu  ymmword ptr [rbp-0xC0], ymm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       vmovdqu  ymmword ptr [rbp-0x60], ymm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      qword ptr [rbp-0xF0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0050
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rax, gword ptr [rbp-0x30]
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, 0x7FED6BE733D0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rax
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x7FED6AAC0030
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xC8], 0x3E8
 
G_M000_IG03:                ;; offset=0x00AA
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00AF
       mov      rdi, 0x7FED6BE734D8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x7FED6BE734E0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x7FED6AAC0040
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
       mov      rdx, qword ptr [rbp-0x80]
       mov      rcx, qword ptr [rbp-0x78]
       mov      rdi, qword ptr [rbp-0x60]
       mov      rsi, qword ptr [rbp-0x58]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x90], rax
       mov      qword ptr [rbp-0x88], rdx
       mov      rdx, qword ptr [rbp-0x90]
       mov      rcx, qword ptr [rbp-0x88]
       mov      rdi, qword ptr [rbp-0x70]
       mov      rsi, qword ptr [rbp-0x68]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA0], rax
       mov      qword ptr [rbp-0x98], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xA0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x019A
       mov      eax, dword ptr [rbp-0xC8]
       dec      eax
       mov      dword ptr [rbp-0xC8], eax
       cmp      dword ptr [rbp-0xC8], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01B1
       lea      rdi, [rbp-0xC8]
       mov      esi, 53
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01C2
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rax
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x7FED6BE735E8
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x7FED6AAC0038
       call     [r11]System.Collections.IEnumerator:MoveNext():ubyte:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x020D
       mov      rdi, rsp
 
G_M000_IG09:                ;; offset=0x0210
       call     G_M000_IG12
       nop      
 
G_M000_IG10:                ;; offset=0x0216
       mov      rdi, 0x7FED6BE73804
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x022D
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0236
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xF0]
 
G_M000_IG13:                ;; offset=0x0249
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG14
       mov      rdi, 0x7FED6BE736F0
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x7FED6BE736F8
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x7FED6AAC0048
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02A2
       mov      rdi, 0x7FED6BE73800
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02B2
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 696

; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 240
       lea      rbp, [rsp+0xF0]
       xor      eax, eax
       mov      qword ptr [rbp-0xE8], rax
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0xE0], ymm8
       vmovdqu  ymmword ptr [rbp-0xC0], ymm8
       vmovdqu  ymmword ptr [rbp-0xA0], ymm8
       vmovdqu  ymmword ptr [rbp-0x80], ymm8
       vmovdqu  ymmword ptr [rbp-0x60], ymm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      qword ptr [rbp-0xF0], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0050
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rax, gword ptr [rbp-0x30]
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, 0x7FED6BE733D0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rax
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x7FED6AAC0068
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xC8], 0x3E8
 
G_M000_IG03:                ;; offset=0x00AA
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00AF
       mov      rdi, 0x7FED6BE734D8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x7FED6BE734E0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x7FED6AAC0078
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
       mov      rdx, qword ptr [rbp-0x80]
       mov      rcx, qword ptr [rbp-0x78]
       mov      rdi, qword ptr [rbp-0x60]
       mov      rsi, qword ptr [rbp-0x58]
       call     [System.Decimal:op_Multiply(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0x90], rax
       mov      qword ptr [rbp-0x88], rdx
       mov      rdx, qword ptr [rbp-0x90]
       mov      rcx, qword ptr [rbp-0x88]
       mov      rdi, qword ptr [rbp-0x70]
       mov      rsi, qword ptr [rbp-0x68]
       call     [System.Decimal:op_Addition(System.Decimal,System.Decimal):System.Decimal]
       mov      qword ptr [rbp-0xA0], rax
       mov      qword ptr [rbp-0x98], rdx
       vmovups  xmm0, xmmword ptr [rbp-0xA0]
       vmovups  xmmword ptr [rbp-0x40], xmm0
 
G_M000_IG05:                ;; offset=0x019A
       mov      eax, dword ptr [rbp-0xC8]
       dec      eax
       mov      dword ptr [rbp-0xC8], eax
       cmp      dword ptr [rbp-0xC8], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01B1
       lea      rdi, [rbp-0xC8]
       mov      esi, 53
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01C2
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rax
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x7FED6BE735E8
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x7FED6AAC0070
       call     [r11]System.Collections.IEnumerator:MoveNext():ubyte:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x020D
       mov      rdi, rsp
 
G_M000_IG09:                ;; offset=0x0210
       call     G_M000_IG12
       nop      
 
G_M000_IG10:                ;; offset=0x0216
       mov      rdi, 0x7FED6BE73804
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x022D
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0236
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0xF0]
 
G_M000_IG13:                ;; offset=0x0249
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG14
       mov      rdi, 0x7FED6BE736F0
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x7FED6BE736F8
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x7FED6AAC0080
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02A2
       mov      rdi, 0x7FED6BE73800
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02B2
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 696

; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: fgCalledCount is 59824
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
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x002A
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      rdi, 0x7FED6BCA8108
       cmp      qword ptr [rbx], rdi
       jne      G_M000_IG21
       cmp      dword ptr [rbx+0x10], 0
       je       G_M000_IG20
       mov      rdi, 0x7FED6BE73900
       call     CORINFO_HELP_NEWSFAST
       mov      r12, rax
       mov      rsi, rbx
       mov      ebx, dword ptr [rsi+0x14]
       lea      rdi, bword ptr [r12+0x08]
       call     CORINFO_HELP_ASSIGN_REF
       xor      rdi, rdi
       mov      gword ptr [r12+0x10], rdi
 
G_M000_IG03:                ;; offset=0x0079
       mov      dword ptr [r12+0x18], edi
       mov      dword ptr [r12+0x1C], ebx
 
G_M000_IG04:                ;; offset=0x0083
       mov      rdi, r12
 
G_M000_IG05:                ;; offset=0x0086
       mov      gword ptr [rbp-0x80], rdi
 
G_M000_IG06:                ;; offset=0x008A
       mov      rsi, 0x7FED6BE73900
       cmp      qword ptr [rdi], rsi
       jne      G_M000_IG16
 
G_M000_IG07:                ;; offset=0x009D
       lea      r12, bword ptr [rdi+0x08]
       mov      rsi, gword ptr [r12]
       mov      eax, dword ptr [r12+0x14]
       cmp      eax, dword ptr [rsi+0x14]
       jne      G_M000_IG15
 
G_M000_IG08:                ;; offset=0x00B3
       mov      eax, dword ptr [r12+0x10]
       cmp      eax, dword ptr [rsi+0x10]
       jae      G_M000_IG13
 
G_M000_IG09:                ;; offset=0x00C1
       mov      rsi, gword ptr [rsi+0x08]
       cmp      eax, dword ptr [rsi+0x08]
       jae      G_M000_IG17
       mov      eax, eax
       mov      rsi, gword ptr [rsi+8*rax+0x10]
       lea      rdi, bword ptr [r12+0x08]
       call     CORINFO_HELP_ASSIGN_REF
       inc      dword ptr [r12+0x10]
       mov      rdi, gword ptr [rbp-0x80]
       mov      rbx, gword ptr [rdi+0x10]
 
G_M000_IG10:                ;; offset=0x00EC
       mov      eax, dword ptr [rbx+0x18]
       mov      ecx, dword ptr [rbx+0x1C]
       mov      rdx, qword ptr [rbx+0x20]
       mov      ebx, dword ptr [rbx+0x10]
       test     ebx, ebx
       jl       G_M000_IG14
 
G_M000_IG11:                ;; offset=0x0101
       xor      r8d, r8d
 
G_M000_IG12:                ;; offset=0x0104
       mov      esi, ebx
       mov      dword ptr [rbp-0x48], eax
       mov      dword ptr [rbp-0x44], ecx
       mov      qword ptr [rbp-0x40], rdx
       mov      dword ptr [rbp-0x58], r8d
       xor      eax, eax
       mov      dword ptr [rbp-0x54], eax
       mov      qword ptr [rbp-0x50], rsi
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x48]
       mov      esi, dword ptr [rbp-0x44]
       mov      rdx, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], r15d
       mov      dword ptr [rbp-0x64], r14d
       mov      qword ptr [rbp-0x60], r13
       mov      dword ptr [rbp-0x78], edi
       mov      dword ptr [rbp-0x74], esi
       mov      qword ptr [rbp-0x70], rdx
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,ubyte)]
       mov      r15d, dword ptr [rbp-0x68]
       mov      r14d, dword ptr [rbp-0x64]
       mov      r13, qword ptr [rbp-0x60]
       mov      rdi, gword ptr [rbp-0x80]
       jmp      G_M000_IG06
 
G_M000_IG13:                ;; offset=0x0170
       mov      rax, gword ptr [r12]
       mov      eax, dword ptr [rax+0x10]
       inc      eax
       mov      dword ptr [r12+0x10], eax
       xor      rax, rax
       mov      gword ptr [r12+0x08], rax
       jmp      SHORT G_M000_IG18
 
G_M000_IG14:                ;; offset=0x0187
       mov      r8d, 0xFFFFFFFF80000000
       neg      ebx
       jmp      G_M000_IG12
 
G_M000_IG15:                ;; offset=0x0194
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG16:                ;; offset=0x019B
       mov      r11, 0x7FED6AAC0090
       call     [r11]System.Collections.IEnumerator:MoveNext():ubyte:this
       test     eax, eax
       je       SHORT G_M000_IG22
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x7FED6AAC0098
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rbx, rax
       jmp      G_M000_IG10
 
G_M000_IG17:                ;; offset=0x01C5
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
G_M000_IG18:                ;; offset=0x01CB
       mov      dword ptr [rbp-0x38], r15d
       mov      dword ptr [rbp-0x34], r14d
       mov      qword ptr [rbp-0x30], r13
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG19:                ;; offset=0x01DF
       add      rsp, 104
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG20:                ;; offset=0x01EE
       mov      rdi, 0x7FED6BED31E8
       call     CORINFO_HELP_GET_GCSTATIC_BASE
       mov      rdi, 0x7FE994000468
       mov      r12, gword ptr [rdi]
       jmp      G_M000_IG04
 
G_M000_IG21:                ;; offset=0x020F
       mov      rdi, rbx
       mov      r11, 0x7FED6AAC0088
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      rdi, rax
       jmp      G_M000_IG05
 
G_M000_IG22:                ;; offset=0x0227
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x7FED6AAC00A0
       call     [r11]System.IDisposable:Dispose():this
       jmp      SHORT G_M000_IG18
 
G_M000_IG23:                ;; offset=0x023A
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
 
G_M000_IG24:                ;; offset=0x0253
       cmp      gword ptr [rbp-0x80], 0
       je       SHORT G_M000_IG25
       mov      rsi, 0x7FED6BE73900
       mov      rdi, gword ptr [rbp-0x80]
       cmp      qword ptr [rdi], rsi
       je       SHORT G_M000_IG25
       mov      r11, 0x7FED6AAC00A0
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG25:                ;; offset=0x027A
       nop      
 
G_M000_IG26:                ;; offset=0x027B
       add      rsp, 8
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
; Total bytes of code 650

