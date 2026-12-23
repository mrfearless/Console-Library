.686
.MMX
.XMM
.model flat, stdcall
option casemap :none

include windows.inc

include kernel32.inc
includelib kernel32.lib

include Console.inc


.CODE


ALIGN 4
;------------------------------------------------------------------------------
; ConsoleCursorHide
; 
; Hides the blinking cursor on the command line.
;
; Parameters:
; 
; None.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .data
;   bCursorVisible DD FALSE
;   
;   .code
;   
;   Invoke ConsoleCursorVisible
;   mov bCursorVisible, eax
;
;   .IF bCursorVisible == TRUE
;      Invoke ConsoleCursorHide
;      mov bCursorVisible, FALSE
;   .ELSE
;      Invoke ConsoleCursorShow
;      mov bCursorVisible, TRUE
;   .ENDIF
;
; See Also:
;
; ConsoleCursorShow, ConsoleCursorVisible
;
;------------------------------------------------------------------------------
ConsoleCursorHide PROC
    LOCAL hConOutput:DWORD
    LOCAL cci:CONSOLE_CURSOR_INFO
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax

    mov cci.dwSize, SIZEOF cci
    mov cci.bVisible, FALSE
    Invoke SetConsoleCursorInfo, hConOutput, Addr cci

    ret
ConsoleCursorHide ENDP

END