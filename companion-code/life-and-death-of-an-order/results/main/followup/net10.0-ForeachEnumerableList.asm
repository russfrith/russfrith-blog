; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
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
       mov      rsi, 0x70C7A291D710
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rax
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x70C7A14D0028
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
 
G_M000_IG03:                ;; offset=0x00A3
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00A8
       mov      rdi, 0x70C7A291D818
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x70C7A291D820
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x70C7A14D0038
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
       mov      rsi, 0x70C7A291D928
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x70C7A14D0030
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0206
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x020C
       mov      rdi, 0x70C7A291DB44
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
       mov      rdi, 0x70C7A291DA30
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x70C7A291DA38
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x70C7A14D0040
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG13:                ;; offset=0x0286
       mov      rdi, 0x70C7A291DB40
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG14:                ;; offset=0x0296
       add      rsp, 8
       ret      
 
; Total bytes of code 667

; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Instrumented Tier0)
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
       mov      rsi, 0x70C7A291D710
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xA8]
       mov      gword ptr [rbp-0xD0], rax
       mov      rdi, gword ptr [rbp-0xD0]
       mov      r11, 0x70C7A14D00A0
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      gword ptr [rbp-0x48], rax
 
G_M000_IG03:                ;; offset=0x00A3
       jmp      G_M000_IG05
 
G_M000_IG04:                ;; offset=0x00A8
       mov      rdi, 0x70C7A291D818
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xB0], rax
       mov      rdi, gword ptr [rbp-0xB0]
       mov      rsi, 0x70C7A291D820
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB0]
       mov      gword ptr [rbp-0xD8], rax
       mov      rdi, gword ptr [rbp-0xD8]
       mov      r11, 0x70C7A14D00B0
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
       mov      rsi, 0x70C7A291D928
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xB8]
       mov      gword ptr [rbp-0xE0], rax
       mov      rdi, gword ptr [rbp-0xE0]
       mov      r11, 0x70C7A14D00A8
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x0206
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x020C
       mov      rdi, 0x70C7A291DB44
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
       mov      rdi, 0x70C7A291DA30
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, gword ptr [rbp-0x48]
       mov      gword ptr [rbp-0xC0], rax
       mov      rdi, gword ptr [rbp-0xC0]
       mov      rsi, 0x70C7A291DA38
       call     CORINFO_HELP_CLASSPROFILE32
       mov      rax, gword ptr [rbp-0xC0]
       mov      gword ptr [rbp-0xE8], rax
       mov      rdi, gword ptr [rbp-0xE8]
       mov      r11, 0x70C7A14D00B8
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG13:                ;; offset=0x0286
       mov      rdi, 0x70C7A291DB40
       call     CORINFO_HELP_COUNTPROFILE32
       nop      
 
G_M000_IG14:                ;; offset=0x0296
       add      rsp, 8
       ret      
 
; Total bytes of code 667

; Assembly listing for method OrderLife.Variants:ForeachEnumerableList(System.Collections.Generic.IEnumerable`1[OrderLife.OrderLine]):System.Decimal (Tier1)
; Emitting BLENDED_CODE for generic X64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 59856
; 4 inlinees with PGO data; 66 single block inlinees; 5 inlinees without PGO data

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
       mov      rdi, 0x70C7A2802898
       cmp      qword ptr [rbx], rdi
       jne      G_M000_IG55
       cmp      dword ptr [rbx+0x10], 0
       jne      SHORT G_M000_IG05
 
G_M000_IG03:                ;; offset=0x0050
       test     byte  ptr [(reloc 0x70c7a2969b88)], 1
       je       G_M000_IG54
 
G_M000_IG04:                ;; offset=0x005D
       mov      rdi, 0x70C3CC000490
       mov      rdi, gword ptr [rdi]
       jmp      SHORT G_M000_IG07
 
G_M000_IG05:                ;; offset=0x006C
       mov      rdi, 0x70C7A291DC40
       call     CORINFO_HELP_NEWSFAST
       mov      r12, rax
       mov      eax, dword ptr [rbx+0x14]
       mov      dword ptr [rbp-0xB4], eax
       lea      rdi, bword ptr [r12+0x08]
       mov      rsi, rbx
       call     CORINFO_HELP_ASSIGN_REF
       xor      rdi, rdi
       mov      gword ptr [r12+0x10], rdi
       mov      ebx, dword ptr [rbp-0xB4]
       mov      dword ptr [r12+0x18], ebx
 
G_M000_IG06:                ;; offset=0x00A6
       mov      dword ptr [r12+0x1C], edi
       mov      rdi, r12
 
G_M000_IG07:                ;; offset=0x00AE
       mov      gword ptr [rbp-0xC0], rdi
 
G_M000_IG08:                ;; offset=0x00B5
       mov      rdi, 0x70C7A291DC40
       mov      rax, gword ptr [rbp-0xC0]
       cmp      qword ptr [rax], rdi
       jne      G_M000_IG49
       lea      rbx, bword ptr [rax+0x08]
       mov      rdi, gword ptr [rbx]
       mov      rsi, rdi
       mov      ecx, dword ptr [rbx+0x10]
       cmp      ecx, dword ptr [rdi+0x14]
       jne      G_M000_IG50
       mov      edi, dword ptr [rbx+0x14]
       cmp      edi, dword ptr [rsi+0x10]
       jae      G_M000_IG46
 
G_M000_IG09:                ;; offset=0x00F1
       mov      rsi, gword ptr [rsi+0x08]
       cmp      edi, dword ptr [rsi+0x08]
       jae      G_M000_IG51
       mov      edi, edi
       mov      rsi, gword ptr [rsi+8*rdi+0x10]
       lea      rdi, bword ptr [rbx+0x08]
       call     CORINFO_HELP_ASSIGN_REF
       inc      dword ptr [rbx+0x14]
       mov      rax, gword ptr [rbp-0xC0]
       mov      rbx, gword ptr [rax+0x10]
 
G_M000_IG10:                ;; offset=0x011C
       mov      edx, dword ptr [rbx+0x18]
       mov      edi, dword ptr [rbx+0x1C]
       mov      rsi, qword ptr [rbx+0x20]
       mov      ecx, dword ptr [rbx+0x10]
       test     ecx, ecx
       jl       G_M000_IG48
 
G_M000_IG11:                ;; offset=0x0131
       xor      r8d, r8d
 
G_M000_IG12:                ;; offset=0x0134
       mov      ecx, ecx
       mov      dword ptr [rbp-0x38], edx
       mov      dword ptr [rbp-0x34], edi
       mov      qword ptr [rbp-0x30], rsi
       mov      dword ptr [rbp-0x48], r8d
       xor      edx, edx
       mov      dword ptr [rbp-0x44], edx
       mov      qword ptr [rbp-0x40], rcx
       add      r8d, dword ptr [rbp-0x38]
       shr      r8d, 16
       movzx    rdx, r8b
       mov      dword ptr [rbp-0x4C], edx
       mov      edi, dword ptr [rbp-0x34]
       or       edi, dword ptr [rbp-0x2C]
       je       G_M000_IG24
 
G_M000_IG13:                ;; offset=0x0168
       cmp      dword ptr [rbp-0x3C], 0
       je       G_M000_IG21
 
G_M000_IG14:                ;; offset=0x0172
       mov      rdx, qword ptr [rbp-0x30]
       lea      rdi, [rbp-0x80]
       mulx     r8, rsi, rcx
       mov      qword ptr [rdi], rsi
       mov      rdi, qword ptr [rbp-0x80]
       mov      qword ptr [rbp-0x68], rdi
       cmp      dword ptr [rbp-0x34], 0
       jne      SHORT G_M000_IG16
 
G_M000_IG15:                ;; offset=0x0190
       mov      qword ptr [rbp-0x60], r8
       mov      esi, 3
       jmp      G_M000_IG27
 
G_M000_IG16:                ;; offset=0x019E
       mov      rdx, qword ptr [rbp-0x30]
       xor      edi, edi
       lea      rsi, [rbp-0x88]
       mulx     rdx, r9, rdi
       mov      qword ptr [rsi], r9
       mov      rdi, qword ptr [rbp-0x88]
       mov      rsi, rdx
       add      r8, rdi
       cmp      r8, rdi
       jae      SHORT G_M000_IG18
 
G_M000_IG17:                ;; offset=0x01C5
       lea      rsi, [rdx+0x01]
 
G_M000_IG18:                ;; offset=0x01C9
       mov      edi, dword ptr [rbp-0x34]
       lea      r9, [rbp-0x90]
       mov      rdx, rcx
       mulx     rcx, r10, rdi
       mov      qword ptr [r9], r10
       mov      rdi, qword ptr [rbp-0x90]
       add      rsi, rcx
       add      r8, rdi
       cmp      r8, rdi
       jae      SHORT G_M000_IG20
 
G_M000_IG19:                ;; offset=0x01F0
       inc      rsi
 
G_M000_IG20:                ;; offset=0x01F3
       mov      qword ptr [rbp-0x60], r8
       mov      qword ptr [rbp-0x58], rsi
       mov      esi, 5
       jmp      SHORT G_M000_IG27
 
G_M000_IG21:                ;; offset=0x0202
       mov      rdx, qword ptr [rbp-0x30]
       mov      edi, ecx
       lea      rsi, [rbp-0x78]
       mulx     rdi, r8, rdi
       mov      qword ptr [rsi], r8
       mov      rdx, qword ptr [rbp-0x78]
       mov      rsi, rdi
       mov      qword ptr [rbp-0x68], rdx
       cmp      dword ptr [rbp-0x34], 0
       je       SHORT G_M000_IG26
 
G_M000_IG22:                ;; offset=0x0225
       mov      esi, ecx
       mov      ecx, dword ptr [rbp-0x34]
       imul     rsi, rcx
       add      rsi, rdi
       mov      rdx, rsi
       shr      rdx, 32
       je       SHORT G_M000_IG26
 
G_M000_IG23:                ;; offset=0x023A
       mov      qword ptr [rbp-0x60], rsi
       mov      esi, 3
       jmp      SHORT G_M000_IG33
 
G_M000_IG24:                ;; offset=0x0245
       cmp      dword ptr [rbp-0x3C], 0
       je       G_M000_IG37
 
G_M000_IG25:                ;; offset=0x024F
       mov      esi, dword ptr [rbp-0x30]
       lea      rdi, [rbp-0x70]
       mov      rdx, rcx
       mulx     rsi, r8, rsi
       mov      qword ptr [rdi], r8
       mov      rdi, qword ptr [rbp-0x70]
       mov      qword ptr [rbp-0x68], rdi
 
G_M000_IG26:                ;; offset=0x0269
       mov      dword ptr [rbp-0x60], esi
       mov      esi, 2
 
G_M000_IG27:                ;; offset=0x0271
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       jne      SHORT G_M000_IG30
 
G_M000_IG28:                ;; offset=0x027D
       test     esi, esi
       je       G_M000_IG39
 
G_M000_IG29:                ;; offset=0x0285
       dec      esi
       lea      rdi, [rbp-0x68]
       mov      edx, esi
       cmp      dword ptr [rdi+4*rdx], 0
       je       SHORT G_M000_IG28
 
G_M000_IG30:                ;; offset=0x0293
       cmp      esi, 2
       ja       SHORT G_M000_IG33
 
G_M000_IG31:                ;; offset=0x0298
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG34
 
G_M000_IG32:                ;; offset=0x02A0
       mov      dword ptr [rbp-0x4C], edx
 
G_M000_IG33:                ;; offset=0x02A3
       lea      rdi, [rbp-0x68]
       mov      edx, dword ptr [rbp-0x4C]
       call     [System.Decimal+DecCalc:ScaleResult(ptr,uint,int):int]
       mov      edx, eax
 
G_M000_IG34:                ;; offset=0x02B2
       mov      rax, qword ptr [rbp-0x68]
       mov      qword ptr [rbp-0x30], rax
       mov      eax, dword ptr [rbp-0x60]
       mov      dword ptr [rbp-0x34], eax
 
G_M000_IG35:                ;; offset=0x02C0
       mov      edi, dword ptr [rbp-0x48]
       xor      edi, dword ptr [rbp-0x38]
       and      edi, 0xFFFFFFFF80000000
       mov      esi, edx
       shl      esi, 16
       or       edi, esi
       mov      dword ptr [rbp-0x38], edi
 
G_M000_IG36:                ;; offset=0x02D6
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
       jmp      G_M000_IG08
 
G_M000_IG37:                ;; offset=0x0328
       mov      edi, dword ptr [rbp-0x30]
       mov      esi, ecx
       imul     rdi, rsi
       mov      edx, dword ptr [rbp-0x4C]
       cmp      edx, 28
       jle      SHORT G_M000_IG45
 
G_M000_IG38:                ;; offset=0x0339
       cmp      edx, 47
       mov      dword ptr [rbp-0x4C], edx
       jle      SHORT G_M000_IG40
 
G_M000_IG39:                ;; offset=0x0341
       vxorps   xmm0, xmm0, xmm0
       vmovups  xmmword ptr [rbp-0x38], xmm0
       jmp      SHORT G_M000_IG36
 
G_M000_IG40:                ;; offset=0x034C
       mov      edx, dword ptr [rbp-0x4C]
       add      edx, -29
       mov      rsi, 0x70C7A15B93B0
       mov      rsi, qword ptr [rsi+8*rdx]
       mov      rax, rdi
       xor      edx, edx
       div      rdx:rax, rsi
       mov      rdx, rax
       imul     rdx, rsi
       sub      rdi, rdx
       mov      rdx, rax
       shr      rsi, 1
       cmp      rdi, rsi
       jb       SHORT G_M000_IG44
 
G_M000_IG41:                ;; offset=0x037D
       cmp      rdi, rsi
       ja       SHORT G_M000_IG43
 
G_M000_IG42:                ;; offset=0x0382
       test     al, 1
       je       SHORT G_M000_IG44
 
G_M000_IG43:                ;; offset=0x0386
       lea      rdx, [rax+0x01]
 
G_M000_IG44:                ;; offset=0x038A
       mov      edi, 28
       mov      rcx, rdx
       mov      edx, edi
       mov      rdi, rcx
       mov      rax, gword ptr [rbp-0xC0]
 
G_M000_IG45:                ;; offset=0x039E
       mov      qword ptr [rbp-0x30], rdi
       jmp      G_M000_IG35
 
G_M000_IG46:                ;; offset=0x03A7
       xor      rcx, rcx
       mov      gword ptr [rbx+0x08], rcx
       mov      dword ptr [rbx+0x14], -1
       jmp      SHORT G_M000_IG52
 
G_M000_IG47:                ;; offset=0x03B6
       mov      rdi, gword ptr [rbp-0xC0]
       mov      r11, 0x70C7A14D00D0
       call     [r11]System.Collections.Generic.IEnumerator`1[System.__Canon]:get_Current():System.__Canon:this
       mov      rbx, rax
       mov      rax, gword ptr [rbp-0xC0]
       jmp      G_M000_IG10
 
G_M000_IG48:                ;; offset=0x03D9
       mov      r8d, 0xFFFFFFFF80000000
       neg      ecx
       jmp      G_M000_IG12
 
G_M000_IG49:                ;; offset=0x03E6
       mov      rdi, rax
       mov      r11, 0x70C7A14D00C8
       call     [r11]System.Collections.IEnumerator:MoveNext():bool:this
       test     eax, eax
       jne      SHORT G_M000_IG47
       jmp      SHORT G_M000_IG56
 
G_M000_IG50:                ;; offset=0x03FC
       call     [System.ThrowHelper:ThrowInvalidOperationException_InvalidOperation_EnumFailedVersion()]
       int3     
 
G_M000_IG51:                ;; offset=0x0403
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
G_M000_IG52:                ;; offset=0x0409
       mov      eax, r14d
       shl      rax, 32
       mov      ecx, r15d
       or       rax, rcx
       mov      rdx, r13
 
G_M000_IG53:                ;; offset=0x0419
       add      rsp, 152
       pop      rbx
       pop      r12
       pop      r13
       pop      r14
       pop      r15
       pop      rbp
       ret      
 
G_M000_IG54:                ;; offset=0x042B
       mov      rdi, 0x70C7A2969AC0
       call     [CORINFO_HELP_GET_GCSTATIC_BASE]
       jmp      G_M000_IG04
 
G_M000_IG55:                ;; offset=0x0440
       mov      rdi, rbx
       mov      r11, 0x70C7A14D00C0
       call     [r11]System.Collections.Generic.IEnumerable`1[System.__Canon]:GetEnumerator():System.Collections.Generic.IEnumerator`1[System.__Canon]:this
       mov      rdi, rax
       jmp      G_M000_IG07
 
G_M000_IG56:                ;; offset=0x0458
       mov      rdi, gword ptr [rbp-0xC0]
       mov      r11, 0x70C7A14D00D8
       call     [r11]System.IDisposable:Dispose():this
       jmp      SHORT G_M000_IG52
 
G_M000_IG57:                ;; offset=0x046E
       push     rax
 
G_M000_IG58:                ;; offset=0x046F
       cmp      gword ptr [rbp-0xC0], 0
       je       SHORT G_M000_IG61
 
G_M000_IG59:                ;; offset=0x0479
       mov      rdi, 0x70C7A291DC40
       mov      rax, gword ptr [rbp-0xC0]
       cmp      qword ptr [rax], rdi
       je       SHORT G_M000_IG61
 
G_M000_IG60:                ;; offset=0x048F
       mov      rdi, rax
       mov      r11, 0x70C7A14D00D8
       call     [r11]System.IDisposable:Dispose():this
 
G_M000_IG61:                ;; offset=0x049F
       nop      
 
G_M000_IG62:                ;; offset=0x04A0
       add      rsp, 8
       ret      
 
; Total bytes of code 1189

