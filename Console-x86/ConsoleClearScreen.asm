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
; ConsoleCls
; 
; Clear the screen of the console.
;
; Parameters:
; 
; None.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .data
;   szConsoleMsg db "Welcome to the console.",0
;   szCRLF DB 13,10,0
;
;   .code
;
;   Invoke ConsoleCls
;   Invoke ConsoleStdOut, Addr szConsoleMsg
;   Invoke ConsoleStdOut, Addr szCRLF
;
; See Also:
;
; ConsoleClearScreen
;
;------------------------------------------------------------------------------
ConsoleCls PROC
    Invoke ConsoleClearScreen
    ret
ConsoleCls ENDP

ALIGN 4
;------------------------------------------------------------------------------
; ClearConsoleScreen
;
; Clear the screen of the console.
;
; Parameters:
; 
; None.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .data
;   szConsoleMsg db "Welcome to the console.",0
;   szCRLF DB 13,10,0
;
;   .code
;
;   Invoke ConsoleClearScreen
;   Invoke ConsoleText, Addr szConsoleMsg
;   Invoke ConsoleText, Addr szCRLF
;
; See Also:
;
; ConsoleCls
;
;------------------------------------------------------------------------------
ConsoleClearScreen PROC USES EBX
    LOCAL hConOutput:DWORD
    LOCAL noc:DWORD
    LOCAL cnt:DWORD
    LOCAL sbi:CONSOLE_SCREEN_BUFFER_INFO

    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax

    Invoke GetConsoleScreenBufferInfo, hConOutput, Addr sbi
    mov eax, sbi.dwSize ; 2 word values returned for screen size

    ; extract the 2 values and multiply them together
    mov ebx, eax
    shr eax, 16
    mul bx
    mov cnt, eax

    Invoke FillConsoleOutputCharacter, hConOutput, 32, cnt, NULL, Addr noc
    movzx ebx, sbi.wAttributes
    Invoke FillConsoleOutputAttribute, hConOutput, ebx, cnt, NULL, Addr noc
    Invoke SetConsoleCursorPosition, hConOutput, NULL
    ret
ConsoleClearScreen ENDP

END



