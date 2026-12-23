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
;   bCursorVisible DQ FALSE
;   
;   .code
;   
;   Invoke ConsoleCursorVisible
;   mov bCursorVisible, rax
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
ConsoleCursorVisible PROC FRAME
    LOCAL hConOutput:QWORD
    LOCAL cci:CONSOLE_CURSOR_INFO
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, rax
    
    mov cci.dwSize, SIZEOF cci
    Invoke GetConsoleCursorInfo, hConOutput, Addr cci
    mov eax, cci.bVisible

    ret
ConsoleCursorVisible ENDP

END