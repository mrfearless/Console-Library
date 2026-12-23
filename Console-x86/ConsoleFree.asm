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
ConsoleFree PROC
    Invoke FreeConsole
    ret
ConsoleFree ENDP

END




