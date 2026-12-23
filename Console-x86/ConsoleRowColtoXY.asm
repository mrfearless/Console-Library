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
; ConsoleRowColtoXY
; 
; Convert a value containing row and column to seperate x and y co-ordinates.
;
; Parameters:
; 
; * dwRowCol - dword value containing the row and column to separate.
; 
; * lpdwXpos - pointer to a dword to store the x co-ordinate.
;
; * lpdwYpos - pointer to a dword to store the y co-ordinate.

; Returns:
; 
; eax contains the combined row and column
;
; Examples:
;
;   .data
;   dwXPos DD 0
;   dwYPos DD 0
;   dwRowCol DD 0
;
;   .code
; 
;   Invoke ConsoleGetPosition, Addr dwXPos, Addr dwYPos
;   Invoke ConsoleXYtoRowCol, dwXPos, dwYPos, Addr dwRowCol
;   Invoke ConsoleRowColtoXY, dwRowCol, Addr dwXPos, dwYPos
;
; See Also:
;
; ConsoleGetPosition, ConsoleSetPosition, ConsoleXYtoRowCol
;
;------------------------------------------------------------------------------
ConsoleRowColtoXY PROC USES EBX dwRowCol:DWORD, lpdwXpos:DWORD, lpdwYpos:DWORD
    LOCAL dwXpos:DWORD
    LOCAL dwYpos:DWORD
    
    mov eax, dwRowCol
    shr eax, 16
    mov dwYpos, eax
    
    mov eax, dwRowCol
    and eax, 0FFFFh
    mov dwXpos, eax
    
    .IF lpdwYpos != 0
        mov ebx, lpdwYpos
        mov eax, dwYpos
        mov [ebx], eax
    .ENDIF
    .IF lpdwXpos != 0
        mov ebx, lpdwXpos
        mov eax, dwXpos
        mov [ebx], eax
    .ENDIF
    
    mov eax, dwRowCol
    ret
ConsoleRowColtoXY ENDP



END







