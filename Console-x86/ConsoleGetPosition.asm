.686
.MMX
.XMM
.model flat, stdcall
option casemap :none

include windows.inc

include kernel32.inc
includelib kernel32.lib

include Console.inc

EXTERNDEF ConsoleXYtoRowCol :PROTO dwXpos:DWORD, dwYpos:DWORD, lpdwRowCol:DWORD


.CODE


ALIGN 4
;------------------------------------------------------------------------------
; ConsoleGetPosition
; 
; Gets the current console position.
;
; Parameters:
; 
; * lpdwXpos - pointer to a dword to store the x co-ordinate.
;
; * lpdwYpos - pointer to a dword to store the y co-ordinate.
; 
; Returns:
; 
; eax contains row and column combined in one dword value.
;
; Examples:
;
;   .data
;   dwXPos DD 0
;   dwYPos DD 0
;   
;   .code
;   
;   Invoke ConsoleGetPosition, Addr dwXPos, Addr dwYPos
;
; See Also:
;
; ConsoleSetPosition, ConsoleXYtoRowCol, ConsoleRowColtoXY
;
;------------------------------------------------------------------------------
ConsoleGetPosition PROC USES EBX lpdwXpos:DWORD, lpdwYpos:DWORD
    LOCAL hConOutput:DWORD
    LOCAL csbi:CONSOLE_SCREEN_BUFFER_INFO
    LOCAL dwXpos:DWORD
    LOCAL dwYpos:DWORD
    LOCAL dwRowCol:DWORD
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax

    Invoke GetConsoleScreenBufferInfo, hConOutput, Addr csbi
    .IF eax == 0
        mov eax, -1
        mov ebx, -1
        shl eax, 16
        mov ax, bx
        ; return -1, -1
        ret
    .ENDIF

    lea ebx, csbi
    movzx eax, word ptr [ebx].CONSOLE_SCREEN_BUFFER_INFO.dwCursorPosition.x
    mov dwXpos, eax
    movzx eax, word ptr [ebx].CONSOLE_SCREEN_BUFFER_INFO.dwCursorPosition.y
    mov dwYpos, eax
    
    .IF lpdwXpos != 0
        mov ebx, lpdwXpos
        mov eax, dwXpos
        mov [ebx], eax
    .ENDIF
    
    .IF lpdwYpos != 0
        mov ebx, lpdwYpos
        mov eax, dwYpos
        mov [ebx], eax
    .ENDIF
    
    Invoke ConsoleXYtoRowCol, dwXpos, dwYpos, Addr dwRowCol
    
    mov eax, dwRowCol
    ret
ConsoleGetPosition ENDP

END

