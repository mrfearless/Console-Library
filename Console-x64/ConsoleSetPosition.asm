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
; ConsoleSetPosition
; 
; Attaches a console to the current process.
;
; Parameters:
; 
; * qwXpos - x co-ordinate to set position to.
;
; * qwYpos - y co-ordinate to set position to.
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
;   qwOriginalXPos DQ 0
;   qwOriginalYPos DQ 0
;   qwNewXPos DQ 0
;   qwNewYPos DQ 0
;   
;   .code
;   
;   Invoke ConsoleStdOut, Addr szConsoleMsg
;
;   ; Save console position
;   Invoke ConsoleGetPosition, Addr qwOriginalXPos, Addr qwOriginalYPos
;
;   Invoke ConsolePause, CON_PAUSE_ANY_KEY_CONTINUE
;   
;   ; Print over the 'welcome' word with 'goodbye'
;   mov rax, qwOriginalYPos
;   dec rax
;   mov qwNewYPos, rax
;   mov qwNewXPos, 0
;   
;   Invoke ConsoleSetPosition, qwNewXPos, qwNewYPos
;   Invoke ConsoleStdOut, Addr szGoodbyeMessage
;
;   ; Set console exit position to skip over pause msg
;   inc qwOriginalYPos
;   Invoke ConsoleSetPosition, 0, qwOriginalYPos
;
; See Also:
;
; ConsoleGetPosition, ConsoleXYtoRowCol, ConsoleRowColtoXY
;
;------------------------------------------------------------------------------
ConsoleSetPosition PROC FRAME USES RBX qwXpos:QWORD, qwYpos:QWORD
    LOCAL hConOutput:QWORD
    LOCAL qwRowCol:QWORD

    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, rax

    Invoke ConsoleXYtoRowCol, qwXpos, qwYpos, Addr qwRowCol

    Invoke SetConsoleCursorPosition, hConOutput, dword ptr qwRowCol
    ret
ConsoleSetPosition ENDP

END

