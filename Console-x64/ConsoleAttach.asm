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

.CONST
IFNDEF ATTACH_PARENT_PROCESS
ATTACH_PARENT_PROCESS            equ -1
ENDIF


.CODE

ALIGN 8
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
;   szMyTitle db "Console Mode Application",0
;   szConsoleMsg db "Welcome to the console.",0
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
ConsoleAttach PROC FRAME
    Invoke AttachConsole, ATTACH_PARENT_PROCESS
    ret
ConsoleAttach ENDP

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleAttachProcess
; 
; Attaches a console to a specified process.
;
; Parameters:
; 
; * qwProcessID - id of process to attach console to. 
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
ConsoleAttachProcess PROC FRAME qwProcessID:QWORD
    .IF qwProcessID == NULL
        Invoke GetCurrentProcessId
    .ELSE
        mov rax, qwProcessID
    .ENDIF
    Invoke AttachConsole, eax
    ret
ConsoleAttachProcess ENDP


END
