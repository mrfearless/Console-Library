.686
.MMX
.XMM
.model flat, stdcall
option casemap :none

include windows.inc

include kernel32.inc
includelib kernel32.lib

include user32.inc
includelib User32.Lib

include Console.inc


.CODE


ALIGN 4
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
ConsoleSendEnterKey PROC
    Invoke GetConsoleWindow
    .IF eax != 0
        Invoke SendMessage, eax, WM_CHAR, VK_RETURN, 0
    .ENDIF
    xor eax, eax
    ret
ConsoleSendEnterKey ENDP


END