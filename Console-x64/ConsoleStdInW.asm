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
; ConsoleStdInW
;
; Get input from the console (UNICODE).
;
; Parameters:
; 
; * lpszWideConInputBuffer - pointer to a buffer to store the console input.
;
; * qwSizeWideConInputBuffer - size of the buffer pointed to by lpszWideConInputBuffer
;
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; See Also:
;
; ConsoleStdOutW, ConsoleStdOutColorW, ConsoleTextColorW
;
;------------------------------------------------------------------------------
ConsoleStdInW PROC FRAME USES RBX lpszWideConInputBuffer:QWORD, qwSizeWideConInputBuffer:QWORD
    LOCAL hConInput:QWORD
    LOCAL qwBytesRead:QWORD

    Invoke GetStdHandle, STD_INPUT_HANDLE
    mov hConInput, rax

    Invoke SetConsoleMode, hConInput, ENABLE_LINE_INPUT or ENABLE_ECHO_INPUT or ENABLE_PROCESSED_INPUT
    Invoke ReadFile, hConInput, lpszWideConInputBuffer, dword ptr qwSizeWideConInputBuffer, Addr qwBytesRead, NULL

    ; strip the CR LF from the result
    mov rbx, lpszWideConInputBuffer
    sub rbx, 2
  @@:
    add rbx, 2
    cmp WORD PTR [rbx], 0
    je @F
    cmp WORD PTR [rbx], 13
    jne @B
    mov WORD PTR [rbx], 0
  @@:

    mov rax, qwBytesRead
    sub rax, 2
    ret
ConsoleStdInW ENDP

END