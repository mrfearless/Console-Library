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
ConsoleTextColor PROC lpszConText:DWORD, Color:DWORD
    Invoke ConsoleStdOutColor, lpszConText, Color
ConsoleTextColor ENDP

ALIGN 4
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
ConsoleStdOutColor PROC lpszConText:DWORD, Color:DWORD
    LOCAL hConOutput:DWORD
    LOCAL dwBytesWritten:DWORD
    LOCAL dwLenConText:DWORD
    LOCAL wOldColorAttrs:WORD
    LOCAL sbi:CONSOLE_SCREEN_BUFFER_INFO
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax
    
    Invoke GetConsoleScreenBufferInfo, hConOutput, Addr sbi
    movzx eax, word ptr sbi.wAttributes
    mov wOldColorAttrs, ax
    
    ;Invoke FlushConsoleInputBuffer, hConOutput
    Invoke SetConsoleTextAttribute, hConOutput, word ptr Color
    
    Invoke lstrlenA, lpszConText
    mov dwLenConText, eax

    Invoke WriteFile, hConOutput, lpszConText, dwLenConText, Addr dwBytesWritten, NULL
    
    ;Invoke FlushConsoleInputBuffer, hConOutput
    Invoke SetConsoleTextAttribute, hConOutput, wOldColorAttrs; // back to default color
    
    mov eax, dwBytesWritten
    ret
ConsoleStdOutColor ENDP


END
