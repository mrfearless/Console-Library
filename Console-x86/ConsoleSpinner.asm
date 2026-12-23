.686
.MMX
.XMM
.model flat, stdcall
option casemap :none

include windows.inc

include kernel32.inc
includelib kernel32.lib

include Console.inc

EXTERNDEF ConsoleStdOut         :PROTO lpszConText:DWORD
EXTERNDEF ConsoleXYtoRowCol     :PROTO dwXpos:DWORD, dwYpos:DWORD, lpdwRowCol:DWORD
EXTERNDEF ConsoleRowColtoXY     :PROTO dwRowCol:DWORD, lpdwXpos:DWORD, lpdwYpos:DWORD
EXTERNDEF ConsoleGetPosition    :PROTO lpdwXpos:DWORD, lpdwYpos:DWORD
EXTERNDEF ConsoleSetPosition    :PROTO dwXpos:DWORD, dwYpos:DWORD
EXTERNDEF ConsoleCursorShow     :PROTO
EXTERNDEF ConsoleCursorHide     :PROTO
EXTERNDEF ConsoleCursorVisible  :PROTO

ConsoleSpinnerProc              PROTO lpParam:DWORD, TimerOrWaitFired:DWORD

.DATA
hQueueSpinner               DD NULL
hTimerSpinner               DD NULL
dwCurrentSpinStep           DD 0
dwMaxSpinStep               DD 0
dwTimeSpinStep              DD 100
dwSpinRowCol                DD 0
szConSpinBuffer             DB 2 DUP (0)
dwOriginalX                 DD 0
dwOriginalY                 DD 0
dwSpinnerX                  DD 0
dwSpinnerY                  DD 0
bSpinnerCursorVisible       DD 0
bSpinnerActive              DD FALSE

lpszConSpinStyle            DD 0
szConSpinStyle1             DB '|', '/', '-', '\', 0
szConSpinStyle2             DB '^', '>', 'v', '<', 0
szConSpinStyle3             DB '+', 'x', 0
szConSpinStyle4             DB '.', 'o', 'O', 'o', 0
szConSpinStyle5             DB '.', '.', 'o', 'o', 'O', 'O', 'o', 'o', 0
szConSpinStyle6             DB "_", "-", "^", "-", 0
szConSpinStyle7             DB ".", "-", "^", "-", 0
szConSpinStyle8             DB "_", "-", "^", "-", "v", 0
szConSpinStyle9             DB ".", "-", "^", "-", "v", 0
szConSpinStyle10            DB "-", "^", "-", "v", 0
szConSpinStyle11            DB '_', '.', 'o', 'O', 'o', '.', 0
szConSpinStyle12            DB  '(', '{', '|', '}', ')', 0
szConSpinStyle13            DB  "|", ".", "!", "'", "!", 0
szConSpinStyle14            DB  ".", "!", "'", "!", 0
szConSpinStyle15            DB  ".", ":", "'", ":", 0
szConSpinStyle16            DB  ".", "'", 0
szConSpinStyle17            DB  ".", "-", "'", "-", 0
szConSpinStyle18            DB  "_", ".", "-", "'", "-", ".", 0
szConSpinStyle19            DB  "<", "|", ">", 0
szConSpinStyle20            DB  ".", "-", "\", "|", "/", "-", 0
szConSpinStyle21            DB  ".", "-", "\", "|", "/", "-", ".", "-", "/", "|", "\", "-", 0
szConSpinStyle22            DB  ".", "-", "+", "T", "+", "-", 0
szConSpinStyle23            DB  ".", "-", "+", "^", "+", "-", 0
szConSpinStyle24            DB  ".", "-", "+", "*", "+", "-", 0
szConSpinStyle25            DB  ".", "-", "+", "*", "^", "*", "+", "-", 0
szConSpinStyle26            DB  " ", " ", " ", "'", "'", "'", "*", "*", ".", '_',0
szConSpinStyle27            DB  "`", "'", "~", "-", ".",0
szConSpinStyle28            DB  "`", "'", "~", "-", ".", "-", "~", "'",0
szConSpinStyle29            DB  "'", "~", "-", ".", "-", "~",0
szConSpinStyle30            DB  "'", "~", "-", "_", "-", "~",0
szConSpinStyle31            DB  "'", "~", "-", ".", "_", ".", "-", "~",0
szConSpinStyle32            DB  ":", ".", ":", ".",0
szConSpinStyle33            DB  ":", ".", ":", ".", ".", ":", ".", ":", ".",0
szConSpinStyle34            DB  ".", " ", ".", " ",0
szConSpinStyle35            DB  "*", " ", "*", " ",0
szConSpinStyle36            DB  "o", " ", "o", " ",0
szConSpinStyle37            DB  "o", " ", ".", " ", "o"," ", ".", " ", "O", " ", ".", " ", "O", " ", ".", " ",0
szConSpinStyle38            DB  "O", " ", "~", " ", "O"," ", "~", " ",0
szConSpinStyle39            DB  "#", "=",0
szConSpinStyle40            DB  "#", " ", "="," ",0
szConSpinStyle41            DB  "*", "o",0
szConSpinStyle42            DB  "*", " ", "o"," ",0
szConSpinStyle43            DB  "*", " ", "o"," ", ".", " ",0
szConSpinStyle44            DB  "d", "|", "b",0
szConSpinStyle45            DB  "-", "+", "=", "#",0
szConSpinStyle46            DB  "-", "~", "=", "#", ">",0
szConSpinStyle47            DB  " ", ".", ":", "-", "=", "+", "*", "#", "%", "@",0
szConSpinStyle48            DB  " ", ".", ":", "-", "=", "+", "*", "#", "%", "@", "@", "%", "#", "*", "+", "=", "-", ":", ".", " ",0


.CODE

ALIGN 4
;------------------------------------------------------------------------------
; ConsoleSpinnerStart
;
; Creates and starts animating a command line spinner.
;
; Parameters:
; 
; * dwSpinStyle - constant indicating the style of spinner to use.
;
; * dwSpinSpeed - milliseconds interval for animating next character in spinner.
;
; * dwXoffset - x offset from current console position to position spinner at.
;
; * dwYoffset - y offset from current console position to position spinner at.
;
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
; 
; Notes:
;
; ``dwSpinStyle`` can be one of the following:
;
; +----------------------+----------------------+---------------------+
; | **Style**            | **Spinner**          | **Notes**           |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE1``    | \|/-\\               | Classic Spinner     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE2``    | ^>v<                 | Spinning Arrows     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE3``    | +x                   | Basic Spinner       |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE4``    | .oOo                 | Balloon 1           |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE5``    | ..ooOOoo             | Balloon 2           |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE6``    | _-^-                 |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE7``    | .-^-0                |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE8``    | _-^-v                |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE9``    | .-^-v                |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE10``   | -^-v                 | Spinning V          |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE11``   | _.oOo.               | Bouncing Ball       |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE12``   | ({|})                | Wiggly Line         |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE13``   | \|.!'!               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE14``   | .!'!                 |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE15``   | .:':                 |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE16``   | .'                   |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE17``   | .-'-                 |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE18``   | _.-'-.               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE19``   | <|>                  |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE20``   | .-\\|/-              | Wiper 1             |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE21``   | .-\\|/-.-/\|\\-      | Wiper 2             |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE22``   | .-+T+-               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE23``   | .-+^+-               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE24``   | .-+*+-               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE25``   | .-+*^*+-             |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE26``   |   \'\'\'\*\*._       | Water Drip          |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE27``   | \`'~-.               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE28``   | \`'~-.-~'            |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE29``   | '~-.-~               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE30``   | '~-_-~               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE31``   | '~-._.-~             |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE32``   | :.:.                 |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE33``   | :.:..:.:.            |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE34``   | . .                  |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE35``   | \* \*                |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE36``   | o o                  |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE37``   | o . o . O . O .      |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE38``   | O ~ O ~              |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE39``   | #=                   |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE40``   | # =                  |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE41``   | \*o                  |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE42``   | \* o                 |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE43``   | \* o .               |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE44``   | d|b                  |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE45``   | -+=#                 |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE46``   | -~=#>                |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE47``   |  .:-=+*#%@           |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_STYLE48``   |  .:-=+*#%@@%#*+=-:.  |                     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_CLASSIC``   | \|/-\\               | Classic Spinner     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_ARROWS``    | ^>v<                 | Spinning Arrows     |
; +----------------------+----------------------+---------------------+
; |``SPINNER_BASIC``     | +x                   | Basic Spinner       |
; +----------------------+----------------------+---------------------+
; |``SPINNER_BALLOON1``  | .oOo                 | Balloon 1           |
; +----------------------+----------------------+---------------------+
; |``SPINNER_BALLOON2``  | ..ooOOoo             | Balloon 2           |
; +----------------------+----------------------+---------------------+
; |``SPINNER_SPINNINGV`` | -^-v                 | Spinning V          |
; +----------------------+----------------------+---------------------+
; |``SPINNER_BOUNCEBALL``| _.oOo.               | Bouncing Ball       |
; +----------------------+----------------------+---------------------+
; |``SPINNER_WIGGLYLINE``| ({|})                | Wiggly Line         |
; +----------------------+----------------------+---------------------+
; |``SPINNER_WIPER1``    | .-\\|/-              | Wiper 1             |
; +----------------------+----------------------+---------------------+
; |``SPINNER_WIPER2``    | .-\\|/-.-/\|\\-      | Wiper 2             |
; +----------------------+----------------------+---------------------+
; |``SPINNER_WATERDRIP`` |   \'\'\'\*\*._       | Water Drip          |
; +----------------------+----------------------+---------------------+
;
; Calls ConsoleSpinnerProc every x milliseconds to advance the spinner char.
;
; Call ConsoleSpinnerStop to finish.
;
; Auto hides the console cursor whilst spinner is active.
;
; If a CR/LF pair is included in console output before calling ConsoleSpinnerStart
; then you may have to adjust the Y offset by a negative value to set the spinner
; y position back up. A CR/LF pair will set the x position to 0.  
;
; Setting a spinner at the end of a line works if there is no CR/LF pair in the 
; last console output. You may need to remember to include a CR/LF pair after the
; spinner stops to allow new console output to continue on a new line.
;
; Examples:
;
;   .data
;   szOutFile DB "[>] ",0
;   szFilename DB "Somefile.txt",0
;   szDone DB "Finished processing file.",0
;   szCRLF DB 13,10,0
;
;   .code
; 
;   Invoke ConsoleStdOut, Addr szOutFile
;   Invoke ConsoleStdOut, Addr szFilename
;   Invoke ConsoleStdOut, Addr szCRLF
;
;   Invoke ConsoleSpinnerStart, SPINNER_WATERDRIP, 75, 1, -1
;   
;   ; Some processing of file occurs, whilst spinner is spinning.
;   
;   Invoke ConsoleSpinnerStop
;
;   Invoke ConsoleStdOut, Addr szDone
;   Invoke ConsoleStdOut, Addr szCRLF
;
; See Also:
;
; ConsoleSpinnerStop
;
;------------------------------------------------------------------------------
ConsoleSpinnerStart PROC USES EBX dwSpinStyle:DWORD, dwSpinSpeed:DWORD, dwXoffset:DWORD, dwYoffset:DWORD
    LOCAL dwX:DWORD
    LOCAL dwY:DWORD
    LOCAL hConOutput:DWORD
    LOCAL dwBytesRead:DWORD
    
    mov bSpinnerActive, FALSE
    
    mov eax, dwSpinSpeed
    .IF eax == 0
        mov eax, 100
    .ENDIF
    mov dwTimeSpinStep, eax
    
    mov eax, dwSpinStyle
    .IF eax == SPINNER_STYLE1
        lea ebx, szConSpinStyle1    ; '|', '/', '-', '\', 0
    .ELSEIF eax == SPINNER_STYLE2
        lea ebx, szConSpinStyle2    ; '^', '>', 'v', '<', 0
    .ELSEIF eax == SPINNER_STYLE3
        lea ebx, szConSpinStyle3    ; '+', 'x', 0
    .ELSEIF eax == SPINNER_STYLE4
        lea ebx, szConSpinStyle4    ; '.', 'o', 'O', 'o', 0
    .ELSEIF eax == SPINNER_STYLE5
        lea ebx, szConSpinStyle5    ; "_", "-", "`", "'", "´", "-", "_", 0
    .ELSEIF eax == SPINNER_STYLE6
        lea ebx, szConSpinStyle6    ; "_", "-", "^", "-", 0
    .ELSEIF eax == SPINNER_STYLE7
        lea ebx, szConSpinStyle7    ; ".", "-", "^", "-", 0
    .ELSEIF eax == SPINNER_STYLE8
        lea ebx, szConSpinStyle8    ; "_", "-", "^", "-", "v", 0
    .ELSEIF eax == SPINNER_STYLE9
        lea ebx, szConSpinStyle9    ; ".", "-", "^", "-", "v", 0
    .ELSEIF eax == SPINNER_STYLE10
        lea ebx, szConSpinStyle10   ; "-", "^", "-", "v", 0
    .ELSEIF eax == SPINNER_STYLE11
        lea ebx, szConSpinStyle11   ; '_', '.', 'o', 'O', 'o', '.', 0
    .ELSEIF eax == SPINNER_STYLE12
        lea ebx, szConSpinStyle12   ; '(', '{', '|', '}', ')', 0
    .ELSEIF eax == SPINNER_STYLE13
        lea ebx, szConSpinStyle13   ; "|", ".", "!", "'", "!", 0
    .ELSEIF eax == SPINNER_STYLE14
        lea ebx, szConSpinStyle14   ; ".", "!", "'", "!", 0
    .ELSEIF eax == SPINNER_STYLE15
        lea ebx, szConSpinStyle15   ; ".", ":", "'", ":", 0
    .ELSEIF eax == SPINNER_STYLE16
        lea ebx, szConSpinStyle16   ; ".", "'", 0
    .ELSEIF eax == SPINNER_STYLE17
        lea ebx, szConSpinStyle17   ; ".", "-", "'", "-", 0
    .ELSEIF eax == SPINNER_STYLE18
        lea ebx, szConSpinStyle18   ; "_", ".", "-", "'", "-", ".", 0
    .ELSEIF eax == SPINNER_STYLE19
        lea ebx, szConSpinStyle19   ; "<", "|", ">", 0
    .ELSEIF eax == SPINNER_STYLE20
        lea ebx, szConSpinStyle20   ; ".", "-", "\", "|", "/", "-", 0
    .ELSEIF eax == SPINNER_STYLE21
        lea ebx, szConSpinStyle21   ; ".", "-", "\", "|", "/", "-", ".", "-", "/", "|", "\", "-", 0
    .ELSEIF eax == SPINNER_STYLE22
        lea ebx, szConSpinStyle22   ; ".", "-", "+", "T", "+", "-", 0
    .ELSEIF eax == SPINNER_STYLE23
        lea ebx, szConSpinStyle23   ; ".", "-", "+", "^", "+", "-", 0
    .ELSEIF eax == SPINNER_STYLE24
        lea ebx, szConSpinStyle24   ; ".", "-", "+", "*", "+", "-", 0
    .ELSEIF eax == SPINNER_STYLE25
        lea ebx, szConSpinStyle25   ; ".", "-", "+", "*", "^", "*", "+", "-", 0
    .ELSEIF eax == SPINNER_STYLE26
        lea ebx, szConSpinStyle26   ; " ", " ", "'", "'", "*", "+", ".", '_',0
    .ELSEIF eax == SPINNER_STYLE26
        lea ebx, szConSpinStyle26   ; " ", " ", " ", "'", "'", "'", "*", "*", ".", '_',0
    .ELSEIF eax == SPINNER_STYLE27
        lea ebx, szConSpinStyle27   ; "`", "'", "~", "-", ".",0
    .ELSEIF eax == SPINNER_STYLE28
        lea ebx, szConSpinStyle28   ; "`", "'", "~", "-", ".", "-", "~", "'",0
    .ELSEIF eax == SPINNER_STYLE29
        lea ebx, szConSpinStyle29   ; "'", "~", "-", ".", "-", "~",0
    .ELSEIF eax == SPINNER_STYLE30
        lea ebx, szConSpinStyle30   ; "'", "~", "-", "_", "-", "~",0
    .ELSEIF eax == SPINNER_STYLE31
        lea ebx, szConSpinStyle31   ; "'", "~", "-", ".", "_", ".", "-", "~",0
    .ELSEIF eax == SPINNER_STYLE32
        lea ebx, szConSpinStyle32   ; ":", ".", ":", ".",0
    .ELSEIF eax == SPINNER_STYLE33
        lea ebx, szConSpinStyle33   ; ":", ".", ":", ".", ".", ":", ".", ":", ".",0
    .ELSEIF eax == SPINNER_STYLE34
        lea ebx, szConSpinStyle34   ; ".", " ", ".", " ",0
    .ELSEIF eax == SPINNER_STYLE35
        lea ebx, szConSpinStyle35   ; "*", " ", "*", " ",0
    .ELSEIF eax == SPINNER_STYLE36
        lea ebx, szConSpinStyle36   ; "o", " ", "o", " ",0
    .ELSEIF eax == SPINNER_STYLE37
        lea ebx, szConSpinStyle37   ; "o", " ", ".", " ", "o"," ", ".", " ", "O", " ", ".", " ", "O", " ", ".", " ",0
    .ELSEIF eax == SPINNER_STYLE38
        lea ebx, szConSpinStyle38   ; "O", " ", "~", " ", "O"," ", "~", " ",0
    .ELSEIF eax == SPINNER_STYLE39
        lea ebx, szConSpinStyle39   ; "#", "=",0
    .ELSEIF eax == SPINNER_STYLE40
        lea ebx, szConSpinStyle40   ; "#", " ", "="," ",0
    .ELSEIF eax == SPINNER_STYLE41
        lea ebx, szConSpinStyle41   ; "*", "o",0
    .ELSEIF eax == SPINNER_STYLE42
        lea ebx, szConSpinStyle42   ; "*", " ", "o"," ",0
    .ELSEIF eax == SPINNER_STYLE43
        lea ebx, szConSpinStyle43   ; "*", " ", "o"," ", ".", " ",0
    .ELSEIF eax == SPINNER_STYLE44
        lea ebx, szConSpinStyle44   ; "d", "|", "b",0
    .ELSEIF eax == SPINNER_STYLE45
        lea ebx, szConSpinStyle45   ; "-", "+", "=", "#",0
    .ELSEIF eax == SPINNER_STYLE46
        lea ebx, szConSpinStyle46   ; "-", "~", "=", "#", ">",0
    .ELSEIF eax == SPINNER_STYLE47
        lea ebx, szConSpinStyle47   ; " ", ".", ":", "-", "=", "+", "*", "#", "%", "@",0
    .ELSEIF eax == SPINNER_STYLE48
        lea ebx, szConSpinStyle48   ; " ", ".", ":", "-", "=", "+", "*", "#", "%", "@", "@", "%", "#", "*", "+", "=", "-", ":", ".", " ",0
    .ELSE
        lea ebx, szConSpinStyle1    ; '|', '/', '-', '\'
    .ENDIF
    
    mov lpszConSpinStyle, ebx
    Invoke lstrlen, lpszConSpinStyle
    mov dwMaxSpinStep, eax
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, eax
    
    ;--------------------------------------------------------------------------
    ; Check If Cursor Is Visable, Save That For Later
    ;--------------------------------------------------------------------------
    Invoke ConsoleCursorVisible
    mov bSpinnerCursorVisible, eax
    
    .IF bSpinnerCursorVisible == TRUE
        Invoke ConsoleCursorHide
    .ENDIF
    
    ;--------------------------------------------------------------------------
    ; Get Original Cursor Position & Calc Spinner Position
    ;--------------------------------------------------------------------------
    Invoke ConsoleGetPosition, Addr dwX, Addr dwY
    mov eax, dwX
    mov dwOriginalX, eax
    mov eax, dwY
    mov dwOriginalY, eax

    mov eax, dwX
    mov ebx, dwXoffset
    .IF sdword ptr ebx > 0
        add eax, ebx 
    .ELSE
        not ebx
        inc ebx
        sub eax, ebx
    .ENDIF
    mov dwSpinnerX, eax
    
    mov eax, dwY
    mov ebx, dwYoffset
    .IF sdword ptr ebx > 0
        add eax, ebx
    .ELSE
        not ebx
        inc ebx
        sub eax, ebx
    .ENDIF
    mov dwSpinnerY, eax
    
    .IF hQueueSpinner != NULL
        mov dwCurrentSpinStep, 0
        ;----------------------------------------------------------------------
        ; Read original character value at current console position for later
        ;----------------------------------------------------------------------
        Invoke ConsoleXYtoRowCol, dwSpinnerX, dwSpinnerY, Addr dwSpinRowCol
        Invoke ReadConsoleOutputCharacter, hConOutput, Addr szConSpinBuffer, 1, dwSpinRowCol, Addr dwBytesRead
        IFDEF DEBUG32
        PrintString szConSpinBuffer
        ENDIF
        
        ;----------------------------------------------------------------------
        ; Modify Existing Timer
        ;----------------------------------------------------------------------
        Invoke ChangeTimerQueueTimer, hQueueSpinner, hTimerSpinner, dwTimeSpinStep, dwTimeSpinStep
        
        mov bSpinnerActive, TRUE
        
    .ELSE
    
        Invoke CreateTimerQueue
        .IF eax != NULL
            mov hQueueSpinner, eax
            
            ;------------------------------------------------------------------
            ; Read original character value at current console position for later
            ;------------------------------------------------------------------
            Invoke ConsoleXYtoRowCol, dwSpinnerX, dwSpinnerY, Addr dwSpinRowCol
            Invoke ReadConsoleOutputCharacter, hConOutput, Addr szConSpinBuffer, 1, dwSpinRowCol, Addr dwBytesRead
            IFDEF DEBUG32
            PrintString szConSpinBuffer
            ENDIF
            
            ;------------------------------------------------------------------
            ; Create Timer
            ;------------------------------------------------------------------
            Invoke CreateTimerQueueTimer, Addr hTimerSpinner, hQueueSpinner, Addr ConsoleSpinnerProc, dwSpinRowCol, dwTimeSpinStep, dwTimeSpinStep, 0
            .IF eax == 0
                Invoke DeleteTimerQueueEx, hQueueSpinner, FALSE
                mov hQueueSpinner, NULL
                mov hTimerSpinner, NULL            
                mov eax, FALSE
            .ELSE
                mov bSpinnerActive, TRUE
                mov eax, TRUE
            .ENDIF
        .ELSE
            mov eax, FALSE
        .ENDIF
    .ENDIF
    
    ret
ConsoleSpinnerStart ENDP

ALIGN 4
;------------------------------------------------------------------------------
; ConsoleSpinnerStop
;
; Stops the console spinner.
;
; Parameters:
; 
; None.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
; 
; Notes:
;
; Restores the console cursor if it was shown before spinner was started.
; Restores the original character overwritten by the spinner when stopped.
; Restores the original console position when spinner is stopped.
;
; Examples:
;
;   .data
;   szOutFile DB "[>] ",0
;   szFilename DB "Somefile.txt",0
;   szDone DB "Finished processing file.",0
;   szCRLF DB 13,10,0
;
;   .code
; 
;   Invoke ConsoleStdOut, Addr szOutFile
;   Invoke ConsoleStdOut, Addr szFilename
;   Invoke ConsoleStdOut, Addr szCRLF
;
;   Invoke ConsoleSpinnerStart, SPINNER_WATERDRIP, 75, 1, -1
;   
;   ; Some processing of file occurs, whilst spinner is spinning.
;   
;   Invoke ConsoleSpinnerStop
;
;   Invoke ConsoleStdOut, Addr szDone
;   Invoke ConsoleStdOut, Addr szCRLF
;
; See Also:
;
; ConsoleSpinnerStart
;
;------------------------------------------------------------------------------
ConsoleSpinnerStop PROC
    LOCAL hConOutput:DWORD
    LOCAL dwBytesWritten:DWORD
    LOCAL dwReturnVal:DWORD
    
    .IF hQueueSpinner != NULL
    
        ;----------------------------------------------------------------------
        ; Modify Existing Timer To Stop It
        ;----------------------------------------------------------------------
        Invoke ChangeTimerQueueTimer, hQueueSpinner, hTimerSpinner, 0FFFFFFEh, 0
        mov dwReturnVal, eax ; save return result
        mov dwCurrentSpinStep, 0
        
        ;----------------------------------------------------------------------
        ; Restore original character at original console position
        ;----------------------------------------------------------------------
        .IF bSpinnerActive == TRUE
            Invoke GetStdHandle, STD_OUTPUT_HANDLE
            mov hConOutput, eax
            Invoke ConsoleSetPosition, dwSpinnerX, dwSpinnerY
            Invoke WriteFile, hConOutput, Addr szConSpinBuffer, 1, Addr dwBytesWritten, NULL
            Invoke ConsoleSetPosition, dwOriginalX, dwOriginalY
            mov bSpinnerActive, FALSE
        .ENDIF
        
    .ELSE
        mov dwReturnVal, FALSE
    .ENDIF
    
    ;--------------------------------------------------------------------------
    ; Restore Cursor Visability
    ;--------------------------------------------------------------------------
    .IF bSpinnerCursorVisible == TRUE
        Invoke ConsoleCursorShow
    .ENDIF
    
    mov eax, dwReturnVal
    ret
ConsoleSpinnerStop ENDP

ALIGN 4
;------------------------------------------------------------------------------
; ConsoleSpinnerProc
;
; Displays the next character in the spinner to the console output.
;
; Parameters:
; 
; * lpParam - timer lpParam parameter.
;
; * TimerOrWaitFired - timer TimerOrWaitFired parameter.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; See Also:
;
; ConsoleSpinnerStart, ConsoleSpinnerStop
;
;------------------------------------------------------------------------------
ConsoleSpinnerProc PROC USES EDI ESI lpParam:DWORD, TimerOrWaitFired:DWORD ; DOCASM_IGNORE
    LOCAL dwXpos:DWORD
    LOCAL dwYpos:DWORD
    LOCAL hConOutput:DWORD
    LOCAL dwBytesWritten:DWORD
    LOCAL szSpinChar[2]:BYTE
    
    .IF bSpinnerActive == TRUE
    
        Invoke GetStdHandle, STD_OUTPUT_HANDLE
        mov hConOutput, eax    
        
        Invoke ConsoleSetPosition, dwSpinnerX, dwSpinnerY
        
        lea edi, szSpinChar
        mov esi, lpszConSpinStyle
        add esi, dwCurrentSpinStep
        movzx eax, byte ptr [esi]
        mov byte ptr [edi], al
        mov byte ptr [edi+1], 0
        
    ;    .IF bSpinnerCursorVisible == TRUE
    ;        Invoke ConsoleCursorHide
    ;    .ENDIF
        
        Invoke WriteFile, hConOutput, Addr szSpinChar, 1, Addr dwBytesWritten, NULL
    
        inc dwCurrentSpinStep
        mov eax, dwCurrentSpinStep
        .IF eax == dwMaxSpinStep
            mov dwCurrentSpinStep, 0
        .ENDIF
        
        Invoke ConsoleSetPosition, dwOriginalX, dwOriginalY
        
    .ENDIF
    
;    .IF bSpinnerCursorVisible == TRUE
;        Invoke ConsoleCursorShow
;    .ENDIF
    
    ret
ConsoleSpinnerProc ENDP


END



