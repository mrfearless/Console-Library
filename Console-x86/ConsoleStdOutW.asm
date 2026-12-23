.686
.MMX
.XMM
.model flat, stdcall
option casemap :none

include windows.inc

include kernel32.inc
includelib kernel32.lib

include Console.inc

CP_UTF      EQU 65001
CP_WIN      EQU 1252

.DATA
IFNDEF ConPreviousCP
ConPreviousCP   DD 0
ENDIF

.CODE


ALIGN 4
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
ConsoleTextW PROC lpszConWideText:DWORD
    Invoke ConsoleStdOutW, lpszConWideText
ConsoleTextW ENDP

ALIGN 4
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
ConsoleStdOutW PROC lpszConWideText:DWORD
    LOCAL hConOutput:DWORD
    LOCAL dwBytesWritten:DWORD
    LOCAL dwLenConText:DWORD
    
    .IF ConPreviousCP == 0
        Invoke GetConsoleOutputCP
        mov ConPreviousCP, eax
    .ENDIF
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax

    Invoke lstrlenW, lpszConWideText
    shl eax, 1 ; x2 for unicode byte count
    mov dwLenConText, eax
    
    Invoke SetConsoleOutputCP, CP_UTF
    Invoke WriteFile, hConOutput, lpszConWideText, dwLenConText, Addr dwBytesWritten, NULL
    Invoke SetConsoleOutputCP, ConPreviousCP

    mov eax, dwBytesWritten
    ret
ConsoleStdOutW ENDP


END