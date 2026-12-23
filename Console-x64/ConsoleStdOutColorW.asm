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
; ConsoleTextColorW
;
; Alias for ConsoleStdOutColorW (UNICODE).
;
; Parameters:
; 
; * lpszConWideText - pointer to a string to output to the console.
;
; * Color - constant defining which colors to use for foreground or background
;
; Returns:
; 
; No of bytes output to console, which is the length of the lpszConWideText 
; string.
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
;   szConsoleMsg db "W",0,"e",0,"l",0,"c",0,"o",0,"m",0,"e",0," ",0,"t",0,"o",0," ",0,"t",0,"h",0,"e",0," ",0,"c",0,"o",0,"n",0,"s",0,"o",0,"l",0,"e",0,".",0
;   szCRLF DB 13,0,10,0,0,0
;
;   .code
; 
;   Invoke ConsoleTextColorW, Addr szConsoleMsg, FOREGROUND_INTENSITY
;   Invoke ConsoleTextW, Addr szCRLF
;
; See Also:
;
; ConsoleStdOutW, ConsoleTextW, ConsoleStdOutColorW, ConsoleStdInW
;
;------------------------------------------------------------------------------
ConsoleTextColorW PROC FRAME lpszConWideText:QWORD, Color:QWORD
    Invoke ConsoleStdOutColorW, lpszConWideText, Color
ConsoleTextColorW ENDP

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleStdOutColorW
;
; Output colored text to the console (UNICODE).
; 
; Parameters:
; 
; * lpszConWideText - pointer to a string to output to the console.
;
; * Color - constant defining which colors to use for foreground or background
;
; Returns:
; 
; No of bytes output to console, which is the length of the lpszConWideText 
; string.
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
;   szConsoleMsg db "W",0,"e",0,"l",0,"c",0,"o",0,"m",0,"e",0," ",0,"t",0,"o",0," ",0,"t",0,"h",0,"e",0," ",0,"c",0,"o",0,"n",0,"s",0,"o",0,"l",0,"e",0,".",0
;   szCRLF DB 13,0,10,0,0,0
;
;   .code
; 
;   Invoke ConsoleStdOutColorW, Addr szConsoleMsg, FOREGROUND_INTENSITY
;   Invoke ConsoleStdOutW, Addr szCRLF
;
; See Also:
;
; ConsoleStdOutW, ConsoleTextW, ConsoleTextColorW, ConsoleStdInW
;
;------------------------------------------------------------------------------
ConsoleStdOutColorW PROC FRAME lpszConWideText:QWORD, Color:QWORD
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
    
    Invoke lstrlenW, lpszConWideText
    mov qwLenConText, rax

    Invoke WriteFile, hConOutput, lpszConWideText, dword ptr qwLenConText, Addr qwBytesWritten, NULL
    
    ;Invoke FlushConsoleInputBuffer, hConOutput
    Invoke SetConsoleTextAttribute, hConOutput, wOldColorAttrs; // back to default color
    
    mov rax, qwBytesWritten
    ret
ConsoleStdOutColorW ENDP


END
