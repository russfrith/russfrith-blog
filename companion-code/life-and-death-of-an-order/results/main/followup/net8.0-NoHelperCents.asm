; Assembly listing for method OrderLife.Variants:NoHelperCents(OrderLife.CentsOrder):long (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 128
       lea      rbp, [rsp+0x80]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x70], xmm8
       vmovdqa  xmmword ptr [rbp-0x60], xmm8
       vmovdqa  xmmword ptr [rbp-0x50], xmm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      qword ptr [rbp-0x80], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0031
       xor      edi, edi
       mov      qword ptr [rbp-0x38], rdi
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsOrder:get_Lines():System.Collections.Generic.List`1[OrderLife.CentsLine]:this]
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0x68], 0x3E8
 
G_M000_IG03:                ;; offset=0x005E
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0060
       mov      rdi, 0x76B8B0F18F10
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x76B8B0F18DD0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rdi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsLine:get_UnitPriceCents():long:this]
       mov      qword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsLine:get_Quantity():int:this]
       movsxd   rdi, eax
       imul     rdi, qword ptr [rbp-0x60]
       add      rdi, qword ptr [rbp-0x38]
       mov      qword ptr [rbp-0x38], rdi
 
G_M000_IG05:                ;; offset=0x00B3
       mov      edi, dword ptr [rbp-0x68]
       dec      edi
       mov      dword ptr [rbp-0x68], edi
       cmp      dword ptr [rbp-0x68], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x00C1
       lea      rdi, [rbp-0x68]
       mov      esi, 42
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x00CF
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x76B8B0F18DD0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x00EB
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x00F3
       nop      
 
G_M000_IG10:                ;; offset=0x00F4
       mov      rdi, 0x76B8B0F18F18
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x0107
       add      rsp, 128
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0110
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x80]
 
G_M000_IG13:                ;; offset=0x0123
       mov      rdi, 0x76B8B0F18F14
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x76B8B0F18DD0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x0147
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 333

; Assembly listing for method OrderLife.Variants:NoHelperCents(OrderLife.CentsOrder):long (Instrumented Tier0)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Instrumented Tier0 code
; rbp based frame
; fully interruptible

G_M000_IG01:                ;; offset=0x0000
       push     rbp
       sub      rsp, 128
       lea      rbp, [rsp+0x80]
       vxorps   xmm8, xmm8, xmm8
       vmovdqa  xmmword ptr [rbp-0x70], xmm8
       vmovdqa  xmmword ptr [rbp-0x60], xmm8
       vmovdqa  xmmword ptr [rbp-0x50], xmm8
       vmovdqa  xmmword ptr [rbp-0x40], xmm8
       mov      qword ptr [rbp-0x80], rsp
       mov      gword ptr [rbp-0x30], rdi
 
G_M000_IG02:                ;; offset=0x0031
       xor      edi, edi
       mov      qword ptr [rbp-0x38], rdi
       mov      rdi, gword ptr [rbp-0x30]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsOrder:get_Lines():System.Collections.Generic.List`1[OrderLife.CentsLine]:this]
       mov      gword ptr [rbp-0x70], rax
       mov      rdi, gword ptr [rbp-0x70]
       lea      rsi, [rbp-0x50]
       cmp      dword ptr [rdi], edi
       call     [System.Collections.Generic.List`1[System.__Canon]:GetEnumerator():System.Collections.Generic.List`1+Enumerator[System.__Canon]:this]
       mov      dword ptr [rbp-0x68], 0x3E8
 
G_M000_IG03:                ;; offset=0x005E
       jmp      SHORT G_M000_IG05
 
G_M000_IG04:                ;; offset=0x0060
       mov      rdi, 0x76B8B0F18F10
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x76B8B0F18DD0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:get_Current():System.__Canon:this]
       mov      gword ptr [rbp-0x58], rax
       mov      rdi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsLine:get_UnitPriceCents():long:this]
       mov      qword ptr [rbp-0x60], rax
       mov      rdi, gword ptr [rbp-0x58]
       cmp      dword ptr [rdi], edi
       call     [OrderLife.CentsLine:get_Quantity():int:this]
       movsxd   rdi, eax
       imul     rdi, qword ptr [rbp-0x60]
       add      rdi, qword ptr [rbp-0x38]
       mov      qword ptr [rbp-0x38], rdi
 
G_M000_IG05:                ;; offset=0x00B3
       mov      edi, dword ptr [rbp-0x68]
       dec      edi
       mov      dword ptr [rbp-0x68], edi
       cmp      dword ptr [rbp-0x68], 0
       jg       SHORT G_M000_IG07
 
G_M000_IG06:                ;; offset=0x00C1
       lea      rdi, [rbp-0x68]
       mov      esi, 42
       call     CORINFO_HELP_PATCHPOINT
 
G_M000_IG07:                ;; offset=0x00CF
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x76B8B0F18DD0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:MoveNext():bool:this]
       test     eax, eax
       jne      G_M000_IG04
 
G_M000_IG08:                ;; offset=0x00EB
       mov      rdi, rsp
       call     G_M000_IG12
 
G_M000_IG09:                ;; offset=0x00F3
       nop      
 
G_M000_IG10:                ;; offset=0x00F4
       mov      rdi, 0x76B8B0F18F18
       call     CORINFO_HELP_COUNTPROFILE32
       mov      rax, qword ptr [rbp-0x38]
 
G_M000_IG11:                ;; offset=0x0107
       add      rsp, 128
       pop      rbp
       ret      
 
G_M000_IG12:                ;; offset=0x0110
       push     rbp
       sub      rsp, 16
       mov      rbp, qword ptr [rdi]
       mov      qword ptr [rsp], rbp
       lea      rbp, [rbp+0x80]
 
G_M000_IG13:                ;; offset=0x0123
       mov      rdi, 0x76B8B0F18F14
       call     CORINFO_HELP_COUNTPROFILE32
       lea      rdi, [rbp-0x50]
       mov      rsi, 0x76B8B0F18DD0
       call     [System.Collections.Generic.List`1+Enumerator[System.__Canon]:Dispose():this]
       nop      
 
G_M000_IG14:                ;; offset=0x0147
       add      rsp, 16
       pop      rbp
       ret      
 
; Total bytes of code 333

; Assembly listing for method OrderLife.Variants:NoHelperCents(OrderLife.CentsOrder):long (Tier1)
; Emitting BLENDED_CODE for X64 with AVX - Unix
; Tier1 code
; optimized code
; optimized using Dynamic PGO
; rbp based frame
; fully interruptible
; with Dynamic PGO: edge weights are invalid, and fgCalledCount is 76576
; 2 inlinees with PGO data; 7 single block inlinees; 0 inlinees without PGO data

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
       mov      rsi, qword ptr [rdi+0x10]
       movsxd   rdi, dword ptr [rdi+0x18]
       imul     rdi, rsi
       add      rax, rdi
 
G_M000_IG04:                ;; offset=0x0020
       mov      edi, dword ptr [rcx+0x10]
       cmp      edx, edi
       jae      SHORT G_M000_IG06
 
G_M000_IG05:                ;; offset=0x0027
       mov      rdi, gword ptr [rcx+0x08]
       cmp      edx, dword ptr [rdi+0x08]
       jae      SHORT G_M000_IG07
       mov      esi, edx
       mov      rdi, gword ptr [rdi+8*rsi+0x10]
       inc      edx
       jmp      SHORT G_M000_IG03
 
G_M000_IG06:                ;; offset=0x003B
       pop      rbp
       ret      
 
G_M000_IG07:                ;; offset=0x003D
       call     CORINFO_HELP_RNGCHKFAIL
       int3     
 
; Total bytes of code 67

