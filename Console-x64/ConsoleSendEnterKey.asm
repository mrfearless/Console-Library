.686
.MMX
.XMM
.x64

option casemap : none
option win64 : 11
option frame : auto
option stackbase : rsp

_WIN64 EQU 1
WINVER equ 0501h

include windows.inc

includelib kernel32.lib

include Console.inc


.CODE


ALIGN 8
;------------------------------------------------------------------------------
; ConsoleSendEnterKey
; 
; Send the return/enter key to the console window.
;
; Parameters:
; 
; None.
;
; Returns:
; 
; None.
;
; Examples:
;
;   .code
;   
;   Invoke ConsoleSendEnterKey
;
; See Also:
;
; ConsolePause
;
;------------------------------------------------------------------------------
ConsoleSendEnterKey PROC FRAME
    Invoke GetConsoleWindow
    .IF rax != 0
        Invoke SendMessage, rax, WM_CHAR, VK_RETURN, 0
    .ENDIF
    xor rax, rax
    ret
ConsoleSendEnterKey ENDP


END