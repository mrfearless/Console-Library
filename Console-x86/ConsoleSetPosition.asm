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
; ConsoleSetPosition
; 
; Sets the consoles current position.
;
; Parameters:
; 
; * dwXpos - x co-ordinate to set position to.
;
; * dwYpos - y co-ordinate to set position to.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .data
;   szConsoleMsg db "Welcome to the console.",13,10,0
;   szGoodbyeMessage db "Goodbye",0
;   dwOriginalXPos DD 0
;   dwOriginalYPos DD 0
;   dwNewXPos DD 0
;   dwNewYPos DD 0
;   
;   .code
;   
;   Invoke ConsoleStdOut, Addr szConsoleMsg
;
;   ; Save console position
;   Invoke ConsoleGetPosition, Addr dwOriginalXPos, Addr dwOriginalYPos
;
;   Invoke ConsolePause, CON_PAUSE_ANY_KEY_CONTINUE
;   
;   ; Print over the 'welcome' word with 'goodbye'
;   mov eax, dwOriginalYPos
;   dec eax
;   mov dwNewYPos, eax
;   mov dwNewXPos, 0
;   
;   Invoke ConsoleSetPosition, dwNewXPos, dwNewYPos
;   Invoke ConsoleStdOut, Addr szGoodbyeMessage
;
;   ; Set console exit position to skip over pause msg
;   inc dwOriginalYPos
;   Invoke ConsoleSetPosition, 0, dwOriginalYPos
;
; See Also:
;
; ConsoleGetPosition, ConsoleXYtoRowCol, ConsoleRowColtoXY
;
;------------------------------------------------------------------------------
ConsoleSetPosition PROC USES EBX dwXpos:DWORD, dwYpos:DWORD
    LOCAL hConOutput:DWORD
    LOCAL dwRowCol:DWORD

    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax

    Invoke ConsoleXYtoRowCol, dwXpos, dwYpos, Addr dwRowCol

    Invoke SetConsoleCursorPosition, hConOutput, dwRowCol
    ret
ConsoleSetPosition ENDP

END

