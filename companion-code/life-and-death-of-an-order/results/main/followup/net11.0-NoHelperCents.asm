; Assembly listing for method OrderLife.Variants:NoHelperCents(OrderLife.CentsOrder):long (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 112
       lea      rbp, [rsp+0x70]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0x70], ymm8
       vmovdqu  ymmword ptr [rbp-0x50], ymm8
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x001D
       mov      dword ptr [rbp-0x64], 0x3E8
       xor      eax, eax
       mov      qword ptr [rbp-0x38], rax
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsOrder:get_Lines():System.Collections.Generic.List`1[OrderLife.CentsLine]:this]
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       nop      
 
G_M000_IG03:                ;; offset=0x004B
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x004D
       mov      rdi, 0x7509132F8220
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7509132F80B0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rdi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsLine:get_UnitPriceCents():long:this]
       mov      qword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsLine:get_Quantity():int:this]
       cdqe     
       imul     rax, qword ptr [rbp-0x60]
       add      rax, qword ptr [rbp-0x38]
       mov      qword ptr [rbp-0x38], rax
 
G_M000_IG05:                ;; offset=0x009F
       mov      eax, dword ptr [rbp-0x64]
       dec      eax
       mov      dword ptr [rbp-0x64], eax
       cmp      dword ptr [rbp-0x64], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x00AD
       lea      rdi, [rbp-0x64]
       mov      esi, 42
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x00BD
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7509132F80B0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x00D9
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x00DF
       mov      rdi, 0x7509132F8228
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x00F2
       add      rsp, 112
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x00F8
       push     rax
 
G_M000_IG12:                ;; offset=0x00F9
       mov      rdi, 0x7509132F8224
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7509132F80B0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG13:                ;; offset=0x011D
       add      rsp, 8
       ret      
 
; Total bytes of code 290

; Assembly listing for method OrderLife.Variants:NoHelperCents(OrderLife.CentsOrder):long (Instrumented Tier0)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible
; compiling with minopt

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 112
       lea      rbp, [rsp+0x70]
       vxorps   xmm8, xmm8, xmm8
       vmovdqu  ymmword ptr [rbp-0x70], ymm8
       vmovdqu  ymmword ptr [rbp-0x50], ymm8
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x001D
       mov      dword ptr [rbp-0x64], 0x3E8
       xor      eax, eax
       mov      qword ptr [rbp-0x38], rax
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsOrder:get_Lines():System.Collections.Generic.List`1[OrderLife.CentsLine]:this]
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       nop      
 
G_M000_IG03:                ;; offset=0x004B
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x004D
       mov      rdi, 0x7509132F8220
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7509132F80B0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rdi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsLine:get_UnitPriceCents():long:this]
       mov      qword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsLine:get_Quantity():int:this]
       cdqe     
       imul     rax, qword ptr [rbp-0x60]
       add      rax, qword ptr [rbp-0x38]
       mov      qword ptr [rbp-0x38], rax
 
G_M000_IG05:                ;; offset=0x009F
       mov      eax, dword ptr [rbp-0x64]
       dec      eax
       mov      dword ptr [rbp-0x64], eax
       cmp      dword ptr [rbp-0x64], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x00AD
       lea      rdi, [rbp-0x64]
       mov      esi, 42
       call     CORINFO_HELP_PATCHPOINT
       jmp      rax
 
G_M000_IG07:                ;; offset=0x00BD
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7509132F80B0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x00D9
       call     G_M000_IG11
       nop      
 
G_M000_IG09:                ;; offset=0x00DF
       mov      rdi, 0x7509132F8228
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x38]
 
G_M000_IG10:                ;; offset=0x00F2
       add      rsp, 112
       pop      rbp
       ret      
 
G_M000_IG11:                ;; offset=0x00F8
       push     rax
 
G_M000_IG12:                ;; offset=0x00F9
       mov      rdi, 0x7509132F8224
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x7509132F80B0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG13:                ;; offset=0x011D
       add      rsp, 8
       ret      
 
; Total bytes of code 290

; Assembly listing for method OrderLife.Variants:NoHelperCents(OrderLife.CentsOrder):long (Tier1)
; Emitting BLENDED_CODE for x64 + VEX on Unix
; Tier1 code
; optimized code
; optimized using Synthesized PGO
; rbp based frame
; fully interruptible
; with Synthesized PGO: fgCalledCount is 83520
; 1 inlinees with PGO data; 7 single block inlinees; 0 inlinees without PGO data

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       mov      rbp, rsp
 
G_M000_IG02:                ;; offset=0x0004
       xor      eax, eax
       mov      rcx, gword ptr [rdi+0x10]
       mov      edx, dword ptr [rcx+0x14]
       xor      edx, edx
       jmp      SHORT G_M000_IG04
 
G_M000_IG03:                ;; offset=0x0011
       mov      rdi, gword ptr [rcx+0x08]
       cmp      edx, dword ptr [rdi+0x08]
       jae      SHORT G_M000_IG06
       mov      rdi, gword ptr [rdi+8*rdx+0x10]
       inc      edx
       mov      rsi, qword ptr [rdi+0x10]
       movsxd   rdi, dword ptr [rdi+0x18]
       imul     rdi, rsi
       add      rax, rdi
 
G_M000_IG04:                ;; offset=0x0030
       cmp      edx, dword ptr [rcx+0x10]
       jb       SHORT G_M000_IG03
 
G_M000_IG05:                ;; offset=0x0035
       pop      rbp
       ret      
 
G_M000_IG06:                ;; offset=0x0037
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 61

