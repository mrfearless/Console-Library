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
; ConsoleAttach
; 
; Attaches a console to the current process.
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
; ConsoleAttachProcess, ConsoleFree, ConsoleStarted
;
;------------------------------------------------------------------------------
ConsoleAttach PROC
    Invoke AttachConsole, ATTACH_PARENT_PROCESS
    ret
ConsoleAttach ENDP

ALIGN 4
;------------------------------------------------------------------------------
; ConsoleAttachProcess
; 
; Attaches a console to a specified process.
;
; Parameters:
; 
; * dwProcessID - id of process to attach console to. 
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .data
;   szMyTitle db "Console Mode Application",0
;   szConsoleMsg db "Welcome to the console.",0
;   szConTitle DB MAX_PATH DUP (0)
;   dwPID DD 0
;
;   .code
; 
;   Invoke ConsoleAttachProcess, dwPID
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
; ConsoleAttach, ConsoleFree, ConsoleStarted
;
;------------------------------------------------------------------------------
ConsoleAttachProcess PROC dwProcessID:DWORD
    .IF dwProcessID == NULL
        Invoke GetCurrentProcessId
    .ELSE
        mov eax, dwProcessID
    .ENDIF
    Invoke AttachConsole, eax
    ret
ConsoleAttachProcess ENDP


END




