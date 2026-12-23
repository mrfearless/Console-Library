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
; ConsoleRowColtoXY
; 
; Convert a value containing row and column to seperate x and y co-ordinates.
;
; Parameters:
; 
; * qwRowCol - qword value containing the row and column to separate.
; 
; * lpqwXpos - pointer to a qword to store the x co-ordinate.
;
; * lpqwYpos - pointer to a qword to store the y co-ordinate.

; Returns:
; 
; rax contains the combined row and column
;
; Examples:
;
;   .data
;   qwXPos DQ 0
;   qwYPos DQ 0
;   qwRowCol DQ 0
;
;   .code
; 
;   Invoke ConsoleGetPosition, Addr qwXPos, Addr qwYPos
;   Invoke ConsoleXYtoRowCol, qwXPos, qwYPos, Addr qwRowCol
;   Invoke ConsoleRowColtoXY, qwRowCol, Addr qwXPos, qwYPos
;
; See Also:
;
; ConsoleGetPosition, ConsoleSetPosition, ConsoleXYtoRowCol
;
;------------------------------------------------------------------------------
ConsoleRowColtoXY PROC FRAME USES RBX qwRowCol:QWORD, lpqwXpos:QWORD, lpqwYpos:QWORD
    LOCAL qwXpos:QWORD
    LOCAL qwYpos:QWORD
    
    mov rax, qwRowCol
    shr rax, 16
    mov qwYpos, rax
    
    mov rax, qwRowCol
    and rax, 0FFFFh
    mov qwXpos, rax
    
    .IF lpqwYpos != 0
        mov rbx, lpqwYpos
        mov rax, qwYpos
        mov [rbx], rax
    .ENDIF
    .IF lpqwXpos != 0
        mov rbx, lpqwXpos
        mov rax, qwXpos
        mov [rbx], rax
    .ENDIF
    
    mov rax, qwRowCol
    ret
ConsoleRowColtoXY ENDP



END







