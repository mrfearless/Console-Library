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
; ConsoleTextW
;
; Alias for ConsoleStdOutW (UNICODE).
;
; Parameters:
; 
; * lpszConWideText - pointer to a unicode string to output to the console.
;
; Returns:
; 
; No of bytes output to console, which is the length of the lpszConWideText 
; string.
; 
; Notes:
;
; Output carriage return and line feed to move the console position to the next
; line, otherwise console output is appended on the current line.  
;
; Examples:
;
;   .data
;   szConsoleMsg db "W",0,"e",0,"l",0,"c",0,"o",0,"m",0,"e",0," ",0,"t",0,"o",0," ",0,"t",0,"h",0,"e",0," ",0,"c",0,"o",0,"n",0,"s",0,"o",0,"l",0,"e",0,".",0
;   szCRLF DB 13,0,10,0,0,0
;
;   .code
; 
;   Invoke ConsoleTextW, Addr szConsoleMsg
;   Invoke ConsoleTextW, Addr szCRLF
;
; See Also:
;
; ConsoleStdOutW, ConsoleStdOutColorW, ConsoleTextColorW, ConsoleStdInW
;
;------------------------------------------------------------------------------
ConsoleTextW PROC FRAME lpszConText:QWORD
    Invoke ConsoleStdOut, lpszConText
ConsoleTextW ENDP

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleStdOutW
;
; Output text to the console (UNICODE).
; 
; Parameters:
; 
; * lpszConWideText - pointer to a unicode string to output to the console.
;
; Returns:
; 
; No of bytes output to console, which is the length of the lpszConWideText 
; string.
; 
; Notes:
;
; Output carriage return and line feed to move the console position to the next
; line, otherwise console output is appended on the current line. 
;
; Examples:
;
;   .data
;   szConsoleMsg db "W",0,"e",0,"l",0,"c",0,"o",0,"m",0,"e",0," ",0,"t",0,"o",0," ",0,"t",0,"h",0,"e",0," ",0,"c",0,"o",0,"n",0,"s",0,"o",0,"l",0,"e",0,".",0
;   szCRLF DB 13,0,10,0,0,0
;
;   .code
; 
;   Invoke ConsoleStdOutW, Addr szConsoleMsg
;   Invoke ConsoleStdOutW, Addr szCRLF
;
; See Also:
;
; ConsoleTextW, ConsoleStdOutColorW, ConsoleTextColorW, ConsoleStdInW
;
;------------------------------------------------------------------------------
ConsoleStdOutW PROC FRAME lpszConText:QWORD
    LOCAL hConOutput:QWORD
    LOCAL qwBytesWritten:QWORD
    LOCAL qwLenConText:QWORD

    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, rax

    Invoke lstrlenW, lpszConText
    mov qwLenConText, rax

    Invoke WriteFile, hConOutput, lpszConText, dword ptr qwLenConText, Addr qwBytesWritten, NULL

    mov rax, qwBytesWritten
    ret
ConsoleStdOutW ENDP




END
