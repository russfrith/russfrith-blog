; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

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
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0049
       mov      dword ptr [rbp-0xC8], 0x3E8
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rax, gword ptr [rbp-0x30]
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, 0x72646A4AD710
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rax
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x726469060028
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
 
G_M000_IG03:                ;; offset=0x00A3
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00A8
       mov      rdi, 0x72646A4AD818
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x72646A4AD820
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x726469060038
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
 
G_M000_IG05:                ;; offset=0x0193
       mov      eax, dword ptr [rbp-0xC8]
       dec      eax
       mov      dword ptr [rbp-0xC8], eax
       cmp      dword ptr [rbp-0xC8], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01AA
       lea      rdi, [rbp-0xC8]
       mov      esi, 53
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01BB
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rax
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x72646A4AD928
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x726469060030
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0206
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x020C
       mov      rdi, 0x72646A4ADB44
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x0223
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x022C
       push     rax
 
G_M000_IG12:                ;; offset=0x022D
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG13
       mov      rdi, 0x72646A4ADA30
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x72646A4ADA38
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x726469060040
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG13:                ;; offset=0x0286
       mov      rdi, 0x72646A4ADB40
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG14:                ;; offset=0x0296
       add      rsp, 8
       ret      
 
; Total bytes of code 667

; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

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
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0049
       mov      dword ptr [rbp-0xC8], 0x3E8
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x40], xmm0
       mov      rax, gword ptr [rbp-0x30]
       mov      gword ptr [rbp-0xA8], rax
       mov      rdi, gword ptr [rbp-0xA8]
       mov      rsi, 0x72646A4AD710
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rax
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x7264690600A0
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
 
G_M000_IG03:                ;; offset=0x00A3
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00A8
       mov      rdi, 0x72646A4AD818
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x72646A4AD820
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x7264690600B0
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
 
G_M000_IG05:                ;; offset=0x0193
       mov      eax, dword ptr [rbp-0xC8]
       dec      eax
       mov      dword ptr [rbp-0xC8], eax
       cmp      dword ptr [rbp-0xC8], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x01AA
       lea      rdi, [rbp-0xC8]
       mov      esi, 53
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x01BB
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB8], rax
       mov      rdi, gword ptr [rbp-0xB8]
       mov      rsi, 0x72646A4AD928
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x7264690600A8
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0206
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x020C
       mov      rdi, 0x72646A4ADB44
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x40]
       mov      rdx, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x0223
       add      rsp, 240
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x022C
       push     rax
 
G_M000_IG12:                ;; offset=0x022D
       cmp      gword ptr [rbp-0x48], 0
       je       SHORT G_M000_IG13
       mov      rdi, 0x72646A4ADA30
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x72646A4ADA38
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x7264690600B8
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG13:                ;; offset=0x0286
       mov      rdi, 0x72646A4ADB40
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG14:                ;; offset=0x0296
       add      rsp, 8
       ret      
 
; Total bytes of code 667

; Assembly listing for method OrderLife.Variants:ForeachEnumerableArray(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Tier1)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 79504
; 5 inlinees with PGO data; 65 single block inlinees; 5 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       push     r15
       push     r14
       push     r13
       push     r12
       push     rbx
       sub      rsp, 152
       lea      rbp, [rsp+0xC0]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0x90], ymm8
       vmovdqu  ymmword ptr [rbp-0x70], ymm8
       mov      rbx, rdi
 
G_M000_IG02:                ;; offset=0x002E
       xor      r15d, r15d
       xor      r14d, r14d
       xor      r13d, r13d
       mov      rdi, 0x72646A3938B0
       cmp      qword ptr [rbx], rdi
       jne      G_M000_IG54
       mov      r12d, dword ptr [rbx+0x08]
       test     r12d, r12d
       jne      G_M000_IG52
 
G_M000_IG03:                ;; offset=0x0057
       mov      rdi, 0x72646A4AE1D8
       test     byte  ptr [(reloc 0x72646a4ae2a0)], 1
       je       G_M000_IG53
 
G_M000_IG04:                ;; offset=0x006E
       mov      rdi, 0x726094000490
       mov      r12, gword ptr [rdi]
 
G_M000_IG05:                ;; offset=0x007B
       mov      gword ptr [rbp-0xB8], r12
 
G_M000_IG06:                ;; offset=0x0082
       mov      rdi, 0x72646A4AE1D8
       mov      r12, gword ptr [rbp-0xB8]
       cmp      qword ptr [r12], rdi
       jne      G_M000_IG47
       mov      edi, dword ptr [r12+0x08]
       inc      edi
       cmp      edi, dword ptr [r12+0x0C]
       jae      G_M000_IG44
 
G_M000_IG07:                ;; offset=0x00AF
       mov      dword ptr [r12+0x08], edi
       mov      edi, dword ptr [r12+0x08]
       cmp      edi, dword ptr [r12+0x0C]
       jae      G_M000_IG48
       mov      r11, gword ptr [r12+0x10]
       cmp      edi, dword ptr [r11+0x08]
       jae      G_M000_IG49
       mov      rbx, gword ptr [r11+8*rdi+0x10]
 
G_M000_IG08:                ;; offset=0x00D8
       mov      edx, dword ptr [rbx+0x18]
       mov      edi, dword ptr [rbx+0x1C]
       mov      rsi, qword ptr [rbx+0x20]
       mov      eax, dword ptr [rbx+0x10]
       test     eax, eax
       jl       G_M000_IG46
 
G_M000_IG09:                ;; offset=0x00ED
       xor      ecx, ecx
 
G_M000_IG10:                ;; offset=0x00EF
       mov      eax, eax
       mov      dword ptr [rbp-0x38], edx
       mov      dword ptr [rbp-0x34], edi
       mov      qword ptr [rbp-0x30], rsi
       mov      dword ptr [rbp-0x48], ecx
       xor      edx, edx
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], rax
       add      ecx, dword ptr [rbp-0x38]
       shr      ecx, 16
       movzx    rdx, cl
       mov      dword ptr [rbp-0x4C], edx
       mov      edi, dword ptr [rbp-0x34]
       or       edi, dword ptr [rbp-0x2C]
       je       G_M000_IG22
 
G_M000_IG11:                ;; offset=0x011F
       cmp      dword ptr [rbp-0x3C], 0
       je       G_M000_IG19
 
G_M000_IG12:                ;; offset=0x0129
       mov      rdx, qword ptr [rbp-0x30]
       lea      rdi, [rbp-0x80]
       mulx     rcx, rsi, rax
       mov      qword ptr [rdi], rsi
       mov      rdi, qword ptr [rbp-0x80]
       mov      qword ptr [rbp-0x68], rdi
       cmp      dword ptr [rbp-0x34], 0
       jne      SHORT G_M000_IG14
 
G_M000_IG13:                ;; offset=0x0147
       mov      qword ptr [rbp-0x60], rcx
       mov      esi, 3
       jmp      G_M000_IG25
 
G_M000_IG14:                ;; offset=0x0155
       mov      rdx, qword ptr [rbp-0x30]
       xor      edi, edi
       lea      rsi, [rbp-0x88]
       mulx     rdx, r8, rdi
       mov      qword ptr [rsi], r8
       mov      rdi, qword ptr [rbp-0x88]
       mov      rsi, rdx
       add      rcx, rdi
       cmp      rcx, rdi
       jae      SHORT G_M000_IG16
 
G_M000_IG15:                ;; offset=0x017C
       lea      rsi, [rdx+0x01]
 
G_M000_IG16:                ;; offset=0x0180
       mov      edi, dword ptr [rbp-0x34]
       lea      r8, [rbp-0x90]
       mov      rdx, rax
       mulx     rax, r9, rdi
       mov      qword ptr [r8], r9
       mov      rdi, qword ptr [rbp-0x90]
       add      rsi, rax
       add      rcx, rdi
       cmp      rcx, rdi
       jae      SHORT G_M000_IG18
 
G_M000_IG17:                ;; offset=0x01A7
       inc      rsi
 
G_M000_IG18:                ;; offset=0x01AA
       mov      qword ptr [rbp-0x60], rcx
       mov      qword ptr [rbp-0x58], rsi
       mov      esi, 5
       jmp      SHORT G_M000_IG25
 
G_M000_IG19:                ;; offset=0x01B9
       mov      rdx, qword ptr [rbp-0x30]
       mov      edi, eax
       lea      rsi, [rbp-0x78]
       mulx     rdi, rcx, rdi
       mov      qword ptr [rsi], rcx
       mov      rdx, qword ptr [rbp-0x78]
       mov      rsi, rdi
       mov      qword ptr [rbp-0x68], rdx
       cmp      dword ptr [rbp-0x34], 0
       je       SHORT G_M000_IG24
 
G_M000_IG20:                ;; offset=0x01DC
       mov      esi, eax
       mov      eax, dword ptr [rbp-0x34]
       imul     rsi, rax
       add      rsi, rdi
       mov      rdx, rsi
       shr      rdx, 32
       je       SHORT G_M000_IG24
 
G_M000_IG21:                ;; offset=0x01F1
       mov      qword ptr [rbp-0x60], rsi
       mov      esi, 3
       jmp      SHORT G_M000_IG31
 
G_M000_IG22:                ;; offset=0x01FC
       cmp      dword ptr [rbp-0x3C], 0
       je       G_M000_IG35
 
G_M000_IG23:                ;; offset=0x0206
       mov      esi, dword ptr [rbp-0x30]
       lea      rdi, [rbp-0x70]
       mov      rdx, rax
       mulx     rsi, rcx, rsi
       mov      qword ptr [rdi], rcx
       mov      rdi, qword ptr [rbp-0x70]
       mov      qword ptr [rbp-0x68], rdi
 
G_M000_IG24:                ;; offset=0x0220
       mov      dword ptr [rbp-0x60], esi
       mov      esi, 2
 
G_M000_IG25:                ;; offset=0x0228
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       jne      SHORT G_M000_IG28
 
G_M000_IG26:                ;; offset=0x0234
       test     esi, esi
       je       G_M000_IG37
 
G_M000_IG27:                ;; offset=0x023C
       dec      esi
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG26
 
G_M000_IG28:                ;; offset=0x024A
       cmp      esi, 2
       ja       SHORT G_M000_IG31
 
G_M000_IG29:                ;; offset=0x024F
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG32
 
G_M000_IG30:                ;; offset=0x0257
       mov      dword ptr [rbp-0x4C], edx
 
G_M000_IG31:                ;; offset=0x025A
       lea      rdi, [rbp-0x68]
       mov      edx, dword ptr [rbp-0x4C]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG32:                ;; offset=0x0269
       mov      rax, qword ptr [rbp-0x68]
       mov      qword ptr [rbp-0x30], rax
       mov      eax, dword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x34], eax
 
G_M000_IG33:                ;; offset=0x0277
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG34:                ;; offset=0x028D
       mov      dword ptr [rbp-0xA0], r15d
       mov      dword ptr [rbp-0x9C], r14d
       mov      qword ptr [rbp-0x98], r13
       vmovups  xmm0, xmmword ptr [rbp-0x38]
       vmovups  xmmword ptr [rbp-0xB0], xmm0
       lea      rdi, [rbp-0xA0]
       lea      rsi, [rbp-0xB0]
       xor      edx, edx
       call     [System.Decimal+DecCalc:DecAddSub(byref,byref,bool)]
       mov      r15d, dword ptr [rbp-0xA0]
       mov      r14d, dword ptr [rbp-0x9C]
       mov      r13, qword ptr [rbp-0x98]
       jmp      G_M000_IG06
 
G_M000_IG35:                ;; offset=0x02DF
       mov      edi, dword ptr [rbp-0x30]
       mov      esi, eax
       imul     rdi, rsi
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG43
 
G_M000_IG36:                ;; offset=0x02F0
       cmp      edx, 47
       mov      dword ptr [rbp-0x4C], edx
       jle      SHORT G_M000_IG38
 
G_M000_IG37:                ;; offset=0x02F8
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      SHORT G_M000_IG34
 
G_M000_IG38:                ;; offset=0x0303
       mov      edx, dword ptr [rbp-0x4C]
       add      edx, -29
       mov      eax, edx
       mov      rdx, 0x7264691493B0
       mov      rsi, qword ptr [rdx+8*rax]
       mov      rax, rdi
       xor      edx, edx
       div      rdx:rax, rsi
       mov      rdx, rax
       imul     rdx, rsi
       sub      rdi, rdx
       mov      rdx, rax
       shr      rsi, 1
       cmp      rdi, rsi
       jb       SHORT G_M000_IG42
 
G_M000_IG39:                ;; offset=0x0336
       cmp      rdi, rsi
       ja       SHORT G_M000_IG41
 
G_M000_IG40:                ;; offset=0x033B
       test     al, 1
       je       SHORT G_M000_IG42
 
G_M000_IG41:                ;; offset=0x033F
       lea      rdx, [rax+0x01]
 
G_M000_IG42:                ;; offset=0x0343
       mov      edi, 28
       mov      rax, rdx
       mov      edx, edi
       mov      rdi, rax
 
G_M000_IG43:                ;; offset=0x0350
       mov      qword ptr [rbp-0x30], rdi
       jmp      G_M000_IG33
 
G_M000_IG44:                ;; offset=0x0359
       mov      edi, dword ptr [r12+0x0C]
       mov      dword ptr [r12+0x08], edi
       jmp      SHORT G_M000_IG50
 
G_M000_IG45:                ;; offset=0x0365
       mov      rdi, r12
       mov      r11, 0x7264690600D0
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rbx, rax
       jmp      G_M000_IG08
 
G_M000_IG46:                ;; offset=0x037D
       mov      ecx, 0xFFFFFFFF80000000
       neg      eax
       jmp      G_M000_IG10
 
G_M000_IG47:                ;; offset=0x0389
       mov      rdi, r12
       mov      r11, 0x7264690600C8
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      SHORT G_M000_IG45
       jmp      G_M000_IG55
 
G_M000_IG48:                ;; offset=0x03A2
       call     [System.ThrowHelper:ThrowInvalidOperationException_EnumCurrent(int)]
       int3     
 
G_M000_IG49:                ;; offset=0x03A9
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
G_M000_IG50:                ;; offset=0x03AF
       mov      eax, r14d
       shl      rax, 32
       mov      ecx, r15d
       or       rax, rcx
       mov      rdx, r13
 
G_M000_IG51:                ;; offset=0x03BF
       add      rsp, 152
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG52:                ;; offset=0x03D1
       mov      rdi, 0x72646A4AE1D8
       call     CORINFO_HELP_NEWSFAST
       mov      gword ptr [rbp-0xC0], rax
       mov      dword ptr [rax+0x08], -1
       mov      dword ptr [rax+0x0C], r12d
       lea      rdi, bword ptr [rax+0x10]
       mov      rsi, rbx
       call     CORINFO_HELP_ASSIGN_REF
       mov      r12, gword ptr [rbp-0xC0]
       jmp      G_M000_IG05
 
G_M000_IG53:                ;; offset=0x040A
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       jmp      G_M000_IG04
 
G_M000_IG54:                ;; offset=0x0415
       mov      rdi, rbx
       mov      r11, 0x7264690600C0
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      r12, rax
       jmp      G_M000_IG05
 
G_M000_IG55:                ;; offset=0x042D
       mov      rdi, r12
       mov      r11, 0x7264690600D8
       call     [r11]System.IDisposable:Dispose():this
       jmp      G_M000_IG50
 
G_M000_IG56:                ;; offset=0x0442
       push     rax
 
G_M000_IG57:                ;; offset=0x0443
       cmp      gword ptr [rbp-0xB8], 0
       je       SHORT G_M000_IG60
 
G_M000_IG58:                ;; offset=0x044D
       mov      rdi, 0x72646A4AE1D8
       mov      r12, gword ptr [rbp-0xB8]
       cmp      qword ptr [r12], rdi
       je       SHORT G_M000_IG60
 
G_M000_IG59:                ;; offset=0x0464
       mov      rdi, r12
       mov      r11, 0x7264690600D8
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG60:                ;; offset=0x0474
       nop      
 
G_M000_IG61:                ;; offset=0x0475
       add      rsp, 8
       ret      
 
; Total bytes of code 1146

