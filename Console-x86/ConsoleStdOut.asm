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
; ConsoleText
;
; Alias for ConsoleStdOut
;
; Parameters:
; 
; * lpszConText - pointer to a string to output to the console.
;
; Returns:
; 
; No of bytes output to console, which is the length of the lpszConText string.
; 
; Notes:
;
; Output carriage return and line feed to move the console position to the next
; line, otherwise console output is appended on the current line.  
;
; Examples:
;
;   .data
;   szConsoleMsg db "Welcome to the console.",0
;   szCRLF DB 13,10,0
;
;   .code
; 
;   Invoke ConsoleText, Addr szConsoleMsg
;   Invoke ConsoleText, Addr szCRLF
;
; See Also:
;
; ConsoleStdErr, ConsoleError, ConsoleStdOut, ConsoleStdOutColor, ConsoleTextColor, ConsoleStdIn
;
;------------------------------------------------------------------------------
ConsoleText PROC lpszConText:DWORD
    Invoke ConsoleStdOut, lpszConText
ConsoleText ENDP

ALIGN 4
;------------------------------------------------------------------------------
; ConsoleStdOut
;
; Output text to the console.
; 
; Parameters:
; 
; * lpszConText - pointer to a string to output to the console.
;
; Returns:
; 
; No of bytes output to console, which is the length of the lpszConText string.
; 
; Notes:
;
; Output carriage return and line feed to move the console position to the next
; line, otherwise console output is appended on the current line. 
;
; Examples:
;
;   .data
;   szConsoleMsg db "Welcome to the console.",0
;   szCRLF DB 13,10,0
;
;   .code
; 
;   Invoke ConsoleStdOut, Addr szConsoleMsg
;   Invoke ConsoleStdOut, Addr szCRLF
;
; See Also:
;
; ConsoleStdErr, ConsoleError, ConsoleText, ConsoleStdOutColor, ConsoleTextColor, ConsoleStdIn
;
;------------------------------------------------------------------------------
ConsoleStdOut PROC lpszConText:DWORD
    LOCAL hConOutput:DWORD
    LOCAL dwBytesWritten:DWORD
    LOCAL dwLenConText:DWORD

    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax

    Invoke lstrlenA, lpszConText
    mov dwLenConText, eax

    Invoke WriteFile, hConOutput, lpszConText, dwLenConText, Addr dwBytesWritten, NULL

    mov eax, dwBytesWritten
    ret
ConsoleStdOut ENDP


END