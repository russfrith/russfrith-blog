; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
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
       mov      rsi, 0x7886145533D0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rax
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x7886131A0030
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xC8], 0x3E8
 
G_M000_IG03:                ;; offset=0x00AA
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00AF
       mov      rdi, 0x7886145534D8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x7886145534E0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x7886131A0040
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
       mov      rsi, 0x7886145535E8
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x7886131A0038
       call     [r11]System.Collections.IEnumerator:MoveNext():ubyte:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x020D
       mov      rdi, rsp
 
G_M000_IG09:                ;; offset=0x0210
       call     G_M000_IG12
       nop      
 
G_M000_IG10:                ;; offset=0x0216
       mov      rdi, 0x788614553804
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
       mov      rdi, 0x7886145536F0
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x7886145536F8
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x7886131A0048
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02A2
       mov      rdi, 0x788614553800
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02B2
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 696

; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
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
       mov      rsi, 0x7886145533D0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rax
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x7886131A0068
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
       mov      dword ptr [rbp-0xC8], 0x3E8
 
G_M000_IG03:                ;; offset=0x00AA
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00AF
       mov      rdi, 0x7886145534D8
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x7886145534E0
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x7886131A0078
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
       mov      rsi, 0x7886145535E8
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x7886131A0070
       call     [r11]System.Collections.IEnumerator:MoveNext():ubyte:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x020D
       mov      rdi, rsp
 
G_M000_IG09:                ;; offset=0x0210
       call     G_M000_IG12
       nop      
 
G_M000_IG10:                ;; offset=0x0216
       mov      rdi, 0x788614553804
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
       mov      rdi, 0x7886145536F0
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x7886145536F8
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x7886131A0080
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG14:                ;; offset=0x02A2
       mov      rdi, 0x788614553800
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG15:                ;; offset=0x02B2
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 696

; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: fgCalledCount is 60632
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
       mov      r11, 0x7886131A0088
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      rdi, rax
       mov      gword ptr [rbp-0x80], rdi
 
G_M000_IG03:                ;; offset=0x0043
       mov      r13, qword ptr [rdi]
       mov      r12, 0x788614553E98
       cmp      r13, r12
       jne      G_M000_IG11
       mov      esi, dword ptr [rdi+0x08]
       inc      esi
       cmp      esi, dword ptr [rdi+0x0C]
       jae      G_M000_IG08
 
G_M000_IG04:                ;; offset=0x0067
       mov      dword ptr [rdi+0x08], esi
       mov      eax, dword ptr [rdi+0x08]
       cmp      eax, dword ptr [rdi+0x0C]
       jae      G_M000_IG10
       mov      rsi, gword ptr [rdi+0x10]
       cmp      eax, dword ptr [rsi+0x08]
       jae      G_M000_IG12
       mov      r13, gword ptr [rsi+8*rax+0x10]
 
G_M000_IG05:                ;; offset=0x0088
       mov      r12d, dword ptr [r13+0x18]
       mov      eax, dword ptr [r13+0x1C]
       mov      rcx, qword ptr [r13+0x20]
       mov      r13d, dword ptr [r13+0x10]
       test     r13d, r13d
       jl       SHORT G_M000_IG09
 
G_M000_IG06:                ;; offset=0x009D
       xor      edx, edx
 
G_M000_IG07:                ;; offset=0x009F
       mov      esi, r13d
       mov      dword ptr [rbp-0x48], r12d
       mov      dword ptr [rbp-0x44], eax
       mov      qword ptr [rbp-0x40], rcx
       mov      dword ptr [rbp-0x58], edx
       xor      eax, eax
       mov      dword ptr [rbp-0x54], eax
       mov      qword ptr [rbp-0x50], rsi
       lea      rdi, [rbp-0x48]
       lea      rsi, [rbp-0x58]
       call     [System.Decimal+DecCalc:VarDecMul(byref,byref)]
       mov      edi, dword ptr [rbp-0x48]
       mov      esi, dword ptr [rbp-0x44]
       mov      rdx, qword ptr [rbp-0x40]
       mov      dword ptr [rbp-0x68], ebx
       mov      dword ptr [rbp-0x64], r15d
       mov      qword ptr [rbp-0x60], r14
       mov      dword ptr [rbp-0x78], edi
       mov      dword ptr [rbp-0x74], esi
       mov      qword ptr [rbp-0x70], rdx
       lea      rdi, [rbp-0x68]
       lea      rsi, [rbp-0x78]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,ubyte)]
       mov      ebx, dword ptr [rbp-0x68]
       mov      r15d, dword ptr [rbp-0x64]
       mov      r14, qword ptr [rbp-0x60]
       mov      rdi, gword ptr [rbp-0x80]
       jmp      G_M000_IG03
 
G_M000_IG08:                ;; offset=0x010A
       mov      eax, dword ptr [rdi+0x0C]
       mov      dword ptr [rdi+0x08], eax
       jmp      SHORT G_M000_IG13
 
G_M000_IG09:                ;; offset=0x0112
       mov      edx, 0xFFFFFFFF80000000
       neg      r13d
       jmp      SHORT G_M000_IG07
 
G_M000_IG10:                ;; offset=0x011C
       mov      edi, eax
       call     [System.ThrowHelper:ThrowInvalidOperationException_EnumCurrent(int)]
       int3     
 
G_M000_IG11:                ;; offset=0x0125
       mov      r11, 0x7886131A0090
       call     [r11]System.Collections.IEnumerator:MoveNext():ubyte:this
       test     eax, eax
       je       SHORT G_M000_IG15
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x7886131A0098
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      r13, rax
       jmp      G_M000_IG05
 
G_M000_IG12:                ;; offset=0x014F
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
G_M000_IG13:                ;; offset=0x0155
       mov      dword ptr [rbp-0x38], ebx
       mov      dword ptr [rbp-0x34], r15d
       mov      qword ptr [rbp-0x30], r14
       mov      rax, qword ptr [rbp-0x38]
       mov      rdx, qword ptr [rbp-0x30]
 
G_M000_IG14:                ;; offset=0x0168
       add      rsp, 104
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG15:                ;; offset=0x0177
       mov      rdi, gword ptr [rbp-0x80]
       mov      r11, 0x7886131A00A0
       call     [r11]System.IDisposable:Dispose():this
       jmp      SHORT G_M000_IG13
 
G_M000_IG16:                ;; offset=0x018A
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
 
G_M000_IG17:                ;; offset=0x01A3
       cmp      gword ptr [rbp-0x80], 0
       je       SHORT G_M000_IG18
       mov      rdi, gword ptr [rbp-0x80]
       mov      r13, qword ptr [rdi]
       mov      r12, 0x788614553E98
       cmp      r13, r12
       je       SHORT G_M000_IG18
       mov      r11, 0x7886131A00A0
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG18:                ;; offset=0x01CD
       nop      
 
G_M000_IG19:                ;; offset=0x01CE
       add      rsp, 8
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
; Total bytes of code 477

