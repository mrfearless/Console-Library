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
; ConsoleXYtoRowCol
; 
; Convert x and y co-ordinates to a value containing the row and column.
;
; Parameters:
; 
; * qwXpos - x co-ordinate to convert.
;
; * qwYpos - y co-ordinate to convert.
; 
; * lpqwRowCol - pointer to a qword value to store the convered value.

; Returns:
; 
; rax contains the combined row and column
;
; Examples:
;
;   .data
;   qwOriginalXPos DQ 0
;   qwOriginalYPos DQ 0
;   qwRowCol DQ 0
;
;   .code
; 
;   Invoke ConsoleGetPosition, Addr qwOriginalXPos, Addr qwOriginalYPos
;   Invoke ConsoleXYtoRowCol, qwOriginalXPos, qwOriginalYPos, Addr qwRowCol
;

; See Also:
;
; ConsoleGetPosition, ConsoleSetPosition, ConsoleRowColtoXY
;
;------------------------------------------------------------------------------
ConsoleXYtoRowCol PROC FRAME USES RBX qwXpos:QWORD, qwYpos:QWORD, lpqwRowCol:QWORD
    LOCAL qwRowCol:QWORD
    
    mov rbx, qwXpos
    mov rax, qwYpos
    shl rax, 16
    mov ax, bx
    mov qwRowCol, rax
    
    .IF lpqwRowCol != 0
        mov rbx, lpqwRowCol
        mov rax, qwRowCol
        mov [rbx], rax
    .ENDIF
    
    mov rax, qwRowCol
    ret
ConsoleXYtoRowCol ENDP

END