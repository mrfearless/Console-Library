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
; ConsoleStdIn
;
; Get input from the console.
;
; Parameters:
; 
; * lpszConInputBuffer - pointer to a buffer to store the console input.
;
; * qwSizeConInputBuffer - size of the buffer pointed to by lpszConInputBuffer
;
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; See Also:
;
; ConsoleStdErr, ConsoleError, ConsoleStdOut, ConsoleText, ConsoleStdOutColor, ConsoleTextColor
;
;------------------------------------------------------------------------------
ConsoleStdIn PROC FRAME USES RBX lpszConInputBuffer:QWORD, qwSizeConInputBuffer:QWORD
    LOCAL hConInput:QWORD
    LOCAL qwBytesRead:QWORD

    Invoke GetStdHandle, STD_INPUT_HANDLE
    mov hConInput, rax

    Invoke SetConsoleMode, hConInput, ENABLE_LINE_INPUT or ENABLE_ECHO_INPUT or ENABLE_PROCESSED_INPUT
    Invoke ReadFile, hConInput, lpszConInputBuffer, dword ptr qwSizeConInputBuffer, Addr qwBytesRead, NULL

    ; strip the CR LF from the result
    mov rbx, lpszConInputBuffer
    sub rbx, 1
  @@:
    add rbx, 1
    cmp BYTE PTR [rbx], 0
    je @F
    cmp BYTE PTR [rbx], 13
    jne @B
    mov BYTE PTR [rbx], 0
  @@:

    mov rax, qwBytesRead
    sub rax, 2
    ret
ConsoleStdIn ENDP


END
