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
ConsoleText PROC FRAME lpszConText:QWORD
    Invoke ConsoleStdOut, lpszConText
ConsoleText ENDP

ALIGN 8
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
ConsoleStdOut PROC FRAME lpszConText:QWORD
    LOCAL hConOutput:QWORD
    LOCAL qwBytesWritten:QWORD
    LOCAL qwLenConText:QWORD

    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, rax

    Invoke lstrlenA, lpszConText
    mov qwLenConText, rax

    Invoke WriteFile, hConOutput, lpszConText, dword ptr qwLenConText, Addr qwBytesWritten, NULL

    mov rax, qwBytesWritten
    ret
ConsoleStdOut ENDP




END
