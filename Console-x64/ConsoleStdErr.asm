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
; ConsoleError
; 
; Alias for ConsoleStdErr
;
; Parameters:
; 
; * lpszErrText - pointer to a string containing the error text to display
;
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .data
;   szConsoleErrMsg db "An error has occurred.",0
;   szCRLF DB 13,10,0
;
;   .code
; 
;   Invoke ConsoleError, Addr szConsoleErrMsg
;   Invoke ConsoleError, Addr szCRLF
;
; See Also:
;
; ConsoleStdErr, ConsoleStdOut, ConsoleText, ConsoleStdOutColor, ConsoleTextColor, ConsoleStdIn
;
;------------------------------------------------------------------------------
ConsoleError PROC lpszErrText:QWORD
    Invoke ConsoleStdErr, lpszErrText
    ret
ConsoleError ENDP

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleError
; 
; Output text to the error console.
;
; Parameters:
; 
; * lpszErrText - pointer to a string containing the error text to display
;
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .data
;   szConsoleErrMsg db "An error has occurred.",0
;   szCRLF DB 13,10,0
;
;   .code
; 
;   Invoke ConsoleStdErr, Addr szConsoleErrMsg
;   Invoke ConsoleStdErr, Addr szCRLF
;
; See Also:
;
; ConsoleError, ConsoleStdOut, ConsoleText, ConsoleStdOutColor, ConsoleTextColor, ConsoleStdIn
;
;------------------------------------------------------------------------------
ConsoleStdErr PROC FRAME lpszErrText:QWORD
    LOCAL hConOutput:QWORD
    LOCAL qwBytesWritten:QWORD
    LOCAL qwLenConText:QWORD

    Invoke GetStdHandle, STD_ERROR_HANDLE
    mov hConOutput, rax

    Invoke lstrlen, lpszErrText
    mov qwLenConText, rax

    Invoke WriteFile, hConOutput, lpszErrText, dword ptr qwLenConText, Addr qwBytesWritten, NULL

    mov rax, qwBytesWritten
    ret
ConsoleStdErr ENDP












END
