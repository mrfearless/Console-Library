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
; ConsoleXYtoRowCol
; 
; Convert x and y co-ordinates to a value containing the row and column.
;
; Parameters:
; 
; * dwXpos - x co-ordinate to convert.
;
; * dwYpos - y co-ordinate to convert.
; 
; * lpdwRowCol - pointer to a dword value to store the convered value.

; Returns:
; 
; eax contains the combined row and column
;
; Examples:
;
;   .data
;   dwOriginalXPos DD 0
;   dwOriginalYPos DD 0
;   dwRowCol DD 0
;
;   .code
; 
;   Invoke ConsoleGetPosition, Addr dwOriginalXPos, Addr dwOriginalYPos
;   Invoke ConsoleXYtoRowCol, dwOriginalXPos, dwOriginalYPos, Addr dwRowCol
;
; See Also:
;
; ConsoleGetPosition, ConsoleSetPosition, ConsoleRowColtoXY
;
;------------------------------------------------------------------------------
ConsoleXYtoRowCol PROC USES EBX dwXpos:DWORD, dwYpos:DWORD, lpdwRowCol:DWORD
    LOCAL dwRowCol:DWORD
    
    mov ebx, dwXpos
    mov eax, dwYpos
    shl eax, 16
    mov ax, bx
    mov dwRowCol, eax
    
    .IF lpdwRowCol != 0
        mov ebx, lpdwRowCol
        mov eax, dwRowCol
        mov [ebx], eax
    .ENDIF
    
    mov eax, dwRowCol
    ret
ConsoleXYtoRowCol ENDP

END

