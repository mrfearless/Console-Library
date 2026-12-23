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
; ConsoleGetTitle
; 
; Retrieves the title bar string for the current console window.
;
; Parameters:
; 
; * lpszConTitle - pointer to a buffer to contain the title text of the console
;
; * dwSizeConTitle - size of the buffer pointed to by the lpszConTitle param.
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
ConsoleGetTitle PROC lpszConTitle:DWORD, dwSizeConTitle:DWORD
    .IF lpszConTitle == 0 || dwSizeConTitle == 0
        xor eax, eax
        ret
    .ENDIF
    Invoke GetConsoleTitle, lpszConTitle, dwSizeConTitle
    ret
ConsoleGetTitle ENDP


END




