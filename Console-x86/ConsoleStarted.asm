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
; ConsoleStarted
;
; Determine if the console was started from explorer or the console.
;
; Parameters:
; 
; None.
;
; Returns:
; 
; TRUE if started from console or FALSE if started via GUI (explorer) 
;
; Examples:
;
;   .data
;   szMyTitle db "Console Mode Application",13,10,0
;   szConsoleMsg db "Welcome to the console.",13,10,0
;   szExplorerMsg db "Please start this application from the console.",13,10,0
;   szConTitle DB MAX_PATH DUP (0)
;   
;   .code
;   
;   Invoke ConsoleStarted
;   .IF eax == TRUE ; Started From Console
;           
;       Invoke ConsoleAttach
;       Invoke ConsoleGetTitle, Addr szConTitle, SIZEOF szConTitle
;       Invoke ConsoleSetTitle, Addr szMyTitle
;       Invoke ConsoleStdOut, Addr szConsoleMsg
;           
;       ; Start main console processing
;           
;       ; Exit main console processing
;           
;       Invoke ConsolePause, CON_PAUSE_ANY_KEY_CONTINUE
;       Invoke ConsoleSetTitle, Addr szConTitle
;       Invoke ConsoleCursorShow
;       Invoke ConsoleFree
;           
;   .ELSE ; Started From Explorer
;           
;       Invoke ConsoleAttach
;       Invoke ConsoleSetTitle, Addr szMyTitle
;       Invoke ConsoleStdOut, Addr szExplorerMsg
;       Invoke ConsolePause, CON_PAUSE_ANY_KEY_EXIT
;       Invoke ConsoleFree
;           
;   .ENDIF
;       
;   Invoke ExitProcess, 0
;   ret
;
; See Also:
;
; ConsoleAttach, ConsoleFree
;
;------------------------------------------------------------------------------
ConsoleStarted PROC
    LOCAL pidbuffer[4]:DWORD
    Invoke GetConsoleProcessList, Addr pidbuffer, 2
    .IF eax == 2
        mov eax, TRUE
    .ELSE    
        mov eax, FALSE
    .ENDIF
    ret
ConsoleStarted ENDP

END    