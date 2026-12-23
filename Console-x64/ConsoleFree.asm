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
; ConsoleFree
; 
; Detaches the calling process from its console.
;
; Parameters:
; 
; None.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .data
;   szMyTitle db "Console Mode Application",13,10,0
;   szConsoleMsg db "Welcome to the console.",13,10,0
;   szConTitle DB MAX_PATH DUP (0)
;
;   .code
; 
;   Invoke ConsoleAttach
;
;   ; Save current console title for later and set our own 
;   Invoke ConsoleGetTitle, Addr szConTitle, SIZEOF szConTitle
;   Invoke ConsoleSetTitle, Addr szMyTitle
; 
;   Invoke ConsoleStdOut, Addr szConsoleMsg
;
;   ; Do other stuff here
;
;   ; Restore console title and free it before exiting.
;   Invoke ConsoleSetTitle, Addr szConTitle
;   Invoke ConsoleFree
;
; See Also:
;
; ConsoleAttach, ConsoleAttachProcess
;
;------------------------------------------------------------------------------
ConsoleFree PROC FRAME
    Invoke FreeConsole
    ret
ConsoleFree ENDP












END
