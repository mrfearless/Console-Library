.686
.model flat, stdcall
option casemap :none

include windows.inc

include kernel32.inc
includelib kernel32.lib

include Console.inc

EXTERNDEF ConsoleStdOut :PROTO :DWORD

.DATA
szConMsgPressAnyKeyCont       DB "Press any key to continue...",0
szConMsgPressAnyKeyExit       DB "Press any key to exit...",0

.CODE


ALIGN 4
;------------------------------------------------------------------------------
; ConsolePause
; 
; Pauses the console, with a message to the user.
;
; Parameters:
; 
; * dwConMsgType - a constant value to determine the pause message to display,
;   can be one of the following:
;
; - ``CON_PAUSE_NO_MSG``
;
; - ``CON_PAUSE_ANY_KEY_CONTINUE``
;
; - ``CON_PAUSE_ANY_KEY_EXIT``
;
; Returns:
; 
; None.
;
; Notes:
;
; If ``dwConMsgType`` is not one of the constants above, it can be an address 
; of a null terminated string to use instead.
;
; Examples:
;
;   .code
;   
;   Invoke ConsolePause, CON_PAUSE_ANY_KEY_CONTINUE
;
; See Also:
;
; ConsoleSendEnterKey
;
;------------------------------------------------------------------------------
ConsolePause PROC PUBLIC USES EBX dwConMsgType:DWORD
    LOCAL hConInput:DWORD
    LOCAL lpNumberOfEventsRead:DWORD
    LOCAL ConInputBuffer:INPUT_RECORD
    
    Invoke GetStdHandle, STD_INPUT_HANDLE
    mov hConInput, eax

    mov eax, dwConMsgType
    .IF eax == CON_PAUSE_NO_MSG
        ; No console message
    .ELSEIF eax == CON_PAUSE_ANY_KEY_CONTINUE
        Invoke ConsoleStdOut, Addr szConMsgPressAnyKeyCont
        
    .ELSEIF eax == CON_PAUSE_ANY_KEY_EXIT
        Invoke ConsoleStdOut, Addr szConMsgPressAnyKeyExit
        
    .ELSEIF eax > 65536
        Invoke ConsoleStdOut, dwConMsgType
    
    .ELSE
        ; No console message
    .ENDIF

again:  

    Invoke ReadConsoleInput, hConInput, Addr ConInputBuffer, 1, Addr lpNumberOfEventsRead
    lea ebx, ConInputBuffer
    movzx eax, word ptr [ebx].INPUT_RECORD.EventType
    .IF eax != KEY_EVENT
        Invoke Sleep, 50
        jmp again
    .ENDIF
    
    lea ebx, ConInputBuffer
    mov eax, [ebx].INPUT_RECORD.KeyEvent.bKeyDown
    .IF eax == 0
        Invoke Sleep, 50
        jmp again
    .ENDIF
    
    xor eax, eax
    ret
ConsolePause ENDP


END