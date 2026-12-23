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
; ConsoleTextColor
;
; Alias for ConsoleStdOutColor
;
; Parameters:
; 
; * lpszConText - pointer to a string to output to the console.
;
; * Color - constant defining which colors to use for foreground or background
;
; Returns:
; 
; No of bytes output to console, which is the length of the lpszConText string.
; 
; Notes:
;
; Color constants can be a combination of the following:
;
; - ``FOREGROUND_BLUE``
;
; - ``FOREGROUND_GREEN``
;
; - ``FOREGROUND_RED``
;
; - ``FOREGROUND_INTENSITY``
;
; - ``FOREGROUND_WHITE``
;
; - ``FOREGROUND_YELLOW``
;
; - ``FOREGROUND_CYAN``
;
; - ``FOREGROUND_MAGENTA``
;
; - ``FOREGROUND_BLACK``
;
; - ``BACKGROUND_BLUE``
;
; - ``BACKGROUND_GREEN``
;
; - ``BACKGROUND_RED``
;
; - ``BACKGROUND_INTENSITY``
;
; - ``BACKGROUND_WHITE``
;
; - ``BACKGROUND_YELLOW``
;
; - ``BACKGROUND_CYAN``
;
; - ``BACKGROUND_MAGENTA``
;
; - ``BACKGROUND_BLACK``
;
; - ``FOREGROUND_INTENSE_RED``
;
; - ``FOREGROUND_INTENSE_GREEN``
;
; - ``FOREGROUND_INTENSE_BLUE``
;
; - ``FOREGROUND_INTENSE_WHITE``
;
; - ``FOREGROUND_INTENSE_YELLOW``
;
; - ``FOREGROUND_INTENSE_CYAN``
;
; - ``FOREGROUND_INTENSE_MAGENTA``
;
; - ``BACKGROUND_INTENSE_RED``
;
; - ``BACKGROUND_INTENSE_GREEN``
;
; - ``BACKGROUND_INTENSE_BLUE``
;
; - ``BACKGROUND_INTENSE_WHITE``
;
; - ``BACKGROUND_INTENSE_YELLOW``
;
; - ``BACKGROUND_INTENSE_CYAN``
;
; - ``BACKGROUND_INTENSE_MAGENTA``
;
; Examples:
;
;   .data
;   szConsoleMsg db "Welcome to the console.",0
;   szCRLF DB 13,10,0
;
;   .code
; 
;   Invoke ConsoleTextColor, Addr szConsoleMsg, FOREGROUND_INTENSITY
;   Invoke ConsoleText, Addr szCRLF
;
; See Also:
;
; ConsoleStdErr, ConsoleError, ConsoleStdOut, ConsoleText, ConsoleStdOutColor, ConsoleStdIn
;
;------------------------------------------------------------------------------
ConsoleTextColor PROC FRAME lpszConText:QWORD, Color:QWORD
    Invoke ConsoleStdOutColor, lpszConText, Color
ConsoleTextColor ENDP

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleStdOutColor
;
; Output colored text to the console.
; 
; Parameters:
; 
; * lpszConText - pointer to a string to output to the console.
;
; * Color - constant defining which colors to use for foreground or background
;
; Returns:
; 
; No of bytes output to console, which is the length of the lpszConText string.
; 
; Notes:
;
; Color constants can be a combination of the following:
;
; - ``FOREGROUND_BLUE``
;
; - ``FOREGROUND_GREEN``
;
; - ``FOREGROUND_RED``
;
; - ``FOREGROUND_INTENSITY``
;
; - ``FOREGROUND_WHITE``
;
; - ``FOREGROUND_YELLOW``
;
; - ``FOREGROUND_CYAN``
;
; - ``FOREGROUND_MAGENTA``
;
; - ``FOREGROUND_BLACK``
;
; - ``BACKGROUND_BLUE``
;
; - ``BACKGROUND_GREEN``
;
; - ``BACKGROUND_RED``
;
; - ``BACKGROUND_INTENSITY``
;
; - ``BACKGROUND_WHITE``
;
; - ``BACKGROUND_YELLOW``
;
; - ``BACKGROUND_CYAN``
;
; - ``BACKGROUND_MAGENTA``
;
; - ``BACKGROUND_BLACK``
;
; - ``FOREGROUND_INTENSE_RED``
;
; - ``FOREGROUND_INTENSE_GREEN``
;
; - ``FOREGROUND_INTENSE_BLUE``
;
; - ``FOREGROUND_INTENSE_WHITE``
;
; - ``FOREGROUND_INTENSE_YELLOW``
;
; - ``FOREGROUND_INTENSE_CYAN``
;
; - ``FOREGROUND_INTENSE_MAGENTA``
;
; - ``BACKGROUND_INTENSE_RED``
;
; - ``BACKGROUND_INTENSE_GREEN``
;
; - ``BACKGROUND_INTENSE_BLUE``
;
; - ``BACKGROUND_INTENSE_WHITE``
;
; - ``BACKGROUND_INTENSE_YELLOW``
;
; - ``BACKGROUND_INTENSE_CYAN``
;
; - ``BACKGROUND_INTENSE_MAGENTA``
;
; Examples:
;
;   .data
;   szConsoleMsg db "Welcome to the console.",0
;   szCRLF DB 13,10,0
;
;   .code
; 
;   Invoke ConsoleStdOutColor, Addr szConsoleMsg, FOREGROUND_INTENSITY
;   Invoke ConsoleStdOut, Addr szCRLF
;
; See Also:
;
; ConsoleStdErr, ConsoleError, ConsoleStdOut, ConsoleText, ConsoleTextColor, ConsoleStdIn
;
;------------------------------------------------------------------------------
ConsoleStdOutColor PROC FRAME lpszConText:QWORD, Color:QWORD
    LOCAL hConOutput:QWORD
    LOCAL qwBytesWritten:QWORD
    LOCAL qwLenConText:QWORD
    LOCAL wOldColorAttrs:WORD
    LOCAL sbi:CONSOLE_SCREEN_BUFFER_INFO
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, rax
    
    Invoke GetConsoleScreenBufferInfo, hConOutput, Addr sbi
    movzx rax, word ptr sbi.wAttributes
    mov wOldColorAttrs, ax
    
    ;Invoke FlushConsoleInputBuffer, hConOutput
    Invoke SetConsoleTextAttribute, hConOutput, word ptr Color
    
    Invoke lstrlenA, lpszConText
    mov qwLenConText, rax

    Invoke WriteFile, hConOutput, lpszConText, dword ptr qwLenConText, Addr qwBytesWritten, NULL
    
    ;Invoke FlushConsoleInputBuffer, hConOutput
    Invoke SetConsoleTextAttribute, hConOutput, wOldColorAttrs; // back to default color
    
    mov rax, qwBytesWritten
    ret
ConsoleStdOutColor ENDP


END
