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
; ConsoleStdIn
;
; Get input from the console.
;
; Parameters:
; 
; * lpszConInputBuffer - pointer to a buffer to store the console input.
;
; * dwSizeConInputBuffer - size of the buffer pointed to by lpszConInputBuffer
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
ConsoleStdIn PROC USES EBX lpszConInputBuffer:DWORD, dwSizeConInputBuffer:DWORD
    LOCAL hConInput:DWORD
    LOCAL dwBytesRead:DWORD
    LOCAL hConOutput:DWORD

    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax
    
    Invoke GetStdHandle, STD_INPUT_HANDLE
    mov hConInput, eax

    Invoke SetConsoleMode, hConInput, ENABLE_LINE_INPUT or ENABLE_ECHO_INPUT or ENABLE_PROCESSED_INPUT
    Invoke ReadFile, hConInput, lpszConInputBuffer, dwSizeConInputBuffer, Addr dwBytesRead, NULL
    Invoke SetConsoleMode, hConOutput, ENABLE_PROCESSED_OUTPUT or ENABLE_WRAP_AT_EOL_OUTPUT 
    ; strip the CR LF from the result
    mov ebx, lpszConInputBuffer
    sub ebx, 1
  @@:
    add ebx, 1
    cmp BYTE PTR [ebx], 0
    je @F
    cmp BYTE PTR [ebx], 13
    jne @B
    mov BYTE PTR [ebx], 0
  @@:

    mov eax, dwBytesRead
    sub eax, 2
    ret
ConsoleStdIn ENDP


END