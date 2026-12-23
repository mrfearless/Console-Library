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
ConsoleError PROC lpszErrText:DWORD
    Invoke ConsoleStdErr, lpszErrText
    ret
ConsoleError ENDP

ALIGN 4
;------------------------------------------------------------------------------
; ConsoleStdErr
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
ConsoleStdErr PROC lpszErrText:DWORD
    LOCAL hConOutput:DWORD
    LOCAL dwBytesWritten:DWORD
    LOCAL dwLenConText:DWORD

    Invoke GetStdHandle, STD_ERROR_HANDLE
    mov hConOutput, eax

    Invoke lstrlen, lpszErrText
    mov dwLenConText, eax

    Invoke WriteFile, hConOutput, lpszErrText, dwLenConText, Addr dwBytesWritten, NULL

    mov eax, dwBytesWritten
    ret
ConsoleStdErr ENDP


END