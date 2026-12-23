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

ConsoleXYtoRowCol PROTO qwXpos:QWORD, qwYpos:QWORD, lpqwRowCol:QWORD


.CODE

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleGetPosition
; 
; Attaches a console to the current process.
;
; Parameters:
; 
; * lpqwXpos - pointer to a qword to store the x co-ordinate.
;
; * lpqwYpos - pointer to a qword to store the y co-ordinate.
; 
; Returns:
; 
; rax contains row and column combined in one qword value.
;
; Examples:
;
;   .data
;   qwXPos DQ 0
;   qwYPos DQ 0
;   
;   .code
;   
;   Invoke ConsoleGetPosition, Addr qwXPos, Addr qwYPos
;
; See Also:
;
; ConsoleSetPosition, ConsoleXYtoRowCol, ConsoleRowColtoXY
;
;------------------------------------------------------------------------------
ConsoleGetPosition PROC FRAME USES RBX lpqwXpos:QWORD, lpqwYpos:QWORD
    LOCAL hConOutput:QWORD
    LOCAL csbi:CONSOLE_SCREEN_BUFFER_INFO
    LOCAL qwXpos:QWORD
    LOCAL qwYpos:QWORD
    LOCAL qwRowCol:QWORD
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, rax

    Invoke GetConsoleScreenBufferInfo, hConOutput, Addr csbi
    .IF rax == 0
        mov rax, -1
        mov rbx, -1
        shl rax, 16
        mov ax, bx
        ; return -1, -1
        ret
    .ENDIF

    lea rbx, csbi
    movzx rax, word ptr [rbx].CONSOLE_SCREEN_BUFFER_INFO.dwCursorPosition
    mov qwXpos, rax
    movzx rax, word ptr [rbx+2].CONSOLE_SCREEN_BUFFER_INFO.dwCursorPosition
    mov qwYpos, rax
    
    .IF lpqwXpos != 0
        mov rbx, lpqwXpos
        mov rax, qwXpos
        mov [rbx], rax
    .ENDIF
    
    .IF lpqwYpos != 0
        mov rbx, lpqwYpos
        mov rax, qwYpos
        mov [rbx], rax
    .ENDIF
    
    Invoke ConsoleXYtoRowCol, qwXpos, qwYpos, Addr qwRowCol
    
    mov rax, qwRowCol
    ret
ConsoleGetPosition ENDP

END

