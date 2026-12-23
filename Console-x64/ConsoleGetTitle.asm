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
; ConsoleGetTitle
; 
; Retrieves the title bar string for the current console window.
;
; Parameters:
; 
; * lpszConTitle - pointer to a buffer to contain the title text of the console
;
; * qwSizeConTitle - size of the buffer pointed to by the lpszConTitle param.
;
; Returns:
; 
; Length, in characters, of the console title, or 0 otherwise.
;
; Examples:
;
;   .data
;   szConTitle DB MAX_PATH DUP (0)
;   
;   .code
;   
;   Invoke ConsoleGetTitle, Addr szConTitle, SIZEOF szConTitle
;
; See Also:
;
; ConsoleSetTitle
;
;------------------------------------------------------------------------------
ConsoleGetTitle PROC FRAME lpszConTitle:QWORD, qwSizeConTitle:QWORD
    .IF lpszConTitle == 0 || qwSizeConTitle == 0
        xor eax, eax
        ret
    .ENDIF
    Invoke GetConsoleTitle, lpszConTitle, dword ptr qwSizeConTitle
    ret
ConsoleGetTitle ENDP












END
