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
; ConsoleCursorVisible
; 
; Determines if the blinking cursor is visible on the command line.
;
; Parameters:
; 
; None.
; 
; Returns:
; 
; TRUE if the cursor is visible, or FALSE otherwise.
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
; ConsoleCursorShow, ConsoleCursorHide
;
;------------------------------------------------------------------------------
ConsoleCursorVisible PROC
    LOCAL hConOutput:DWORD
    LOCAL cci:CONSOLE_CURSOR_INFO
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax
    
    mov cci.dwSize, SIZEOF cci
    Invoke GetConsoleCursorInfo, hConOutput, Addr cci
    mov eax, cci.bVisible

    ret
ConsoleCursorVisible ENDP

END