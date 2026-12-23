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
; ConsoleStdInW
;
; Get input from the console (UNICODE).
;
; Parameters:
; 
; * lpszWideConInputBuffer - pointer to a buffer to store the console input.
;
; * dwSizeWideConInputBuffer - size of the buffer pointed to by lpszWideConInputBuffer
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
ConsoleStdInW PROC USES EBX lpszWideConInputBuffer:DWORD, dwSizeWideConInputBuffer:DWORD
    LOCAL hConInput:DWORD
    LOCAL dwBytesRead:DWORD

    Invoke GetStdHandle, STD_INPUT_HANDLE
    mov hConInput, eax

    Invoke SetConsoleMode, hConInput, ENABLE_LINE_INPUT or ENABLE_ECHO_INPUT or ENABLE_PROCESSED_INPUT
    Invoke ReadFile, hConInput, lpszWideConInputBuffer, dwSizeWideConInputBuffer, Addr dwBytesRead, NULL

    ; strip the CR LF from the result
    mov ebx, lpszWideConInputBuffer
    sub ebx, 2
  @@:
    add ebx, 2
    cmp WORD PTR [ebx], 0
    je @F
    cmp WORD PTR [ebx], 13
    jne @B
    mov WORD PTR [ebx], 0
  @@:

    mov eax, dwBytesRead
    sub eax, 2
    ret
ConsoleStdInW ENDP


END