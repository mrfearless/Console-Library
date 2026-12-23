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
;include wincon.inc

includelib kernel32.lib

include Console.inc


EXTERNDEF ConsoleStdOut :PROTO :QWORD



.DATA
szConMsgPressAnyKeyCont       DB "Press any key to continue...",0
szConMsgPressAnyKeyExit       DB "Press any key to exit...",0

.CODE

ALIGN 8
;------------------------------------------------------------------------------
; ConsolePause
; 
; Pauses the console, with a message to the user.
;
; Parameters:
; 
; * qwConMsgType - a constant value to determine the pause message to display,
;   can be one of the following:
;
; - `CON_PAUSE_NO_MSG`
; - `CON_PAUSE_ANY_KEY_CONTINUE`
; - `CON_PAUSE_ANY_KEY_EXIT`
;
; Returns:
; 
; None.
;
; Notes:
;
; If ``qwConMsgType`` is not one of the constants above, it can be an address 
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
ConsolePause PROC FRAME USES RBX qwConMsgType:QWORD
    LOCAL hConInput:QWORD
    LOCAL lpNumberOfEventsRead:QWORD
    LOCAL ConInputBuffer:INPUT_RECORD
    
    Invoke GetStdHandle, STD_INPUT_HANDLE
    mov hConInput, rax

    mov rax, qwConMsgType
    .IF rax == CON_PAUSE_NO_MSG
        ; No console message
    .ELSEIF rax == CON_PAUSE_ANY_KEY_CONTINUE
        Invoke ConsoleStdOut, Addr szConMsgPressAnyKeyCont
        
    .ELSEIF rax == CON_PAUSE_ANY_KEY_EXIT
        Invoke ConsoleStdOut, Addr szConMsgPressAnyKeyExit
        
    .ELSEIF rax > 65536
        Invoke ConsoleStdOut, qwConMsgType
    
    .ELSE
        ; No console message
    .ENDIF

again:  

    Invoke ReadConsoleInput, hConInput, Addr ConInputBuffer, 1, Addr lpNumberOfEventsRead
    lea rbx, ConInputBuffer
    movzx rax, word ptr [rbx].INPUT_RECORD.EventType
    .IF rax != KEY_EVENT
        Invoke Sleep, 50
        jmp again
    .ENDIF
    ;cmp ConsoleInputBuffer.EventType, KEY_EVENT
    ;jnz again
    
    lea rbx, ConInputBuffer
    mov eax, [rbx].INPUT_RECORD.Event.KeyEvent.bKeyDown
    .IF rax == 0
        Invoke Sleep, 50
        jmp again
    .ENDIF
    ;cmp ConsoleInputBuffer.KeyEvent.bKeyDown, 0
    ;jz again
    
    ret
ConsolePause ENDP






END
