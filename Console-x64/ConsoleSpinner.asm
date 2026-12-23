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

ConsoleStdOut         PROTO lpszConText:QWORD
ConsoleXYtoRowCol     PROTO qwXpos:QWORD, qwYpos:QWORD, lpqwRowCol:QWORD
ConsoleRowColtoXY     PROTO qwRowCol:QWORD, lpqwXpos:QWORD, lpqwYpos:QWORD
ConsoleGetPosition    PROTO lpqwXpos:QWORD, lpqwYpos:QWORD
ConsoleSetPosition    PROTO qwXpos:QWORD, qwYpos:QWORD
ConsoleCursorShow     PROTO
ConsoleCursorHide     PROTO
ConsoleCursorVisible  PROTO

ConsoleSpinnerProc    PROTO lpParam:QWORD, TimerOrWaitFired:QWORD


.DATA
hQueueSpinner               DQ NULL
hTimerSpinner               DQ NULL
qwCurrentSpinStep           DQ 0
qwMaxSpinStep               DQ 0
qwTimeSpinStep              DQ 100
qwSpinRowCol                DQ 0
szConSpinBuffer             DB 2 DUP (0)
qwOriginalX                 DQ 0
qwOriginalY                 DQ 0
qwSpinnerX                  DQ 0
qwSpinnerY                  DQ 0
bSpinnerCursorVisible       DQ 0
bSpinnerActive              DQ FALSE

lpszConSpinStyle            DQ 0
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

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleSpinnerStart
;
; Creates and starts animating a command line spinner.
;
; Parameters:
; 
; * qwSpinStyle - constant indicating the style of spinner to use.
;
; * qwSpinSpeed - milliseconds interval for animating next character in spinner.
;
; * qwXoffset - x offset from current console position to position spinner at.
;
; * qwYoffset - y offset from current console position to position spinner at.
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
ConsoleSpinnerStart PROC FRAME USES RBX qwSpinStyle:QWORD, qwSpinSpeed:QWORD, qwXoffset:QWORD, qwYoffset:QWORD
    LOCAL qwX:QWORD
    LOCAL qwY:QWORD
    LOCAL hConOutput:QWORD
    LOCAL qwBytesRead:QWORD
    
    mov bSpinnerActive, FALSE
    
    mov rax, qwSpinSpeed
    .IF rax == 0
        mov rax, 100
    .ENDIF
    mov qwTimeSpinStep, rax
    
    mov rax, qwSpinStyle
    .IF rax == SPINNER_STYLE1
        lea rbx, szConSpinStyle1    ; '|', '/', '-', '\', 0
    .ELSEIF rax == SPINNER_STYLE2
        lea rbx, szConSpinStyle2    ; '^', '>', 'v', '<', 0
    .ELSEIF rax == SPINNER_STYLE3
        lea rbx, szConSpinStyle3    ; '+', 'x', 0
    .ELSEIF rax == SPINNER_STYLE4
        lea rbx, szConSpinStyle4    ; '.', 'o', 'O', 'o', 0
    .ELSEIF rax == SPINNER_STYLE5
        lea rbx, szConSpinStyle5    ; "_", "-", "`", "'", "´", "-", "_", 0
    .ELSEIF rax == SPINNER_STYLE6
        lea rbx, szConSpinStyle6    ; "_", "-", "^", "-", 0
    .ELSEIF rax == SPINNER_STYLE7
        lea rbx, szConSpinStyle7    ; ".", "-", "^", "-", 0
    .ELSEIF rax == SPINNER_STYLE8
        lea rbx, szConSpinStyle8    ; "_", "-", "^", "-", "v", 0
    .ELSEIF rax == SPINNER_STYLE9
        lea rbx, szConSpinStyle9    ; ".", "-", "^", "-", "v", 0
    .ELSEIF rax == SPINNER_STYLE10
        lea rbx, szConSpinStyle10   ; "-", "^", "-", "v", 0
    .ELSEIF rax == SPINNER_STYLE11
        lea rbx, szConSpinStyle11   ; '_', '.', 'o', 'O', 'o', '.', 0
    .ELSEIF rax == SPINNER_STYLE12
        lea rbx, szConSpinStyle12   ; '(', '{', '|', '}', ')', 0
    .ELSEIF rax == SPINNER_STYLE13
        lea rbx, szConSpinStyle13   ; "|", ".", "!", "'", "!", 0
    .ELSEIF rax == SPINNER_STYLE14
        lea rbx, szConSpinStyle14   ; ".", "!", "'", "!", 0
    .ELSEIF rax == SPINNER_STYLE15
        lea rbx, szConSpinStyle15   ; ".", ":", "'", ":", 0
    .ELSEIF rax == SPINNER_STYLE16
        lea rbx, szConSpinStyle16   ; ".", "'", 0
    .ELSEIF rax == SPINNER_STYLE17
        lea rbx, szConSpinStyle17   ; ".", "-", "'", "-", 0
    .ELSEIF rax == SPINNER_STYLE18
        lea rbx, szConSpinStyle18   ; "_", ".", "-", "'", "-", ".", 0
    .ELSEIF rax == SPINNER_STYLE19
        lea rbx, szConSpinStyle19   ; "<", "|", ">", 0
    .ELSEIF rax == SPINNER_STYLE20
        lea rbx, szConSpinStyle20   ; ".", "-", "\", "|", "/", "-", 0
    .ELSEIF rax == SPINNER_STYLE21
        lea rbx, szConSpinStyle21   ; ".", "-", "\", "|", "/", "-", ".", "-", "/", "|", "\", "-", 0
    .ELSEIF rax == SPINNER_STYLE22
        lea rbx, szConSpinStyle22   ; ".", "-", "+", "T", "+", "-", 0
    .ELSEIF rax == SPINNER_STYLE23
        lea rbx, szConSpinStyle23   ; ".", "-", "+", "^", "+", "-", 0
    .ELSEIF rax == SPINNER_STYLE24
        lea rbx, szConSpinStyle24   ; ".", "-", "+", "*", "+", "-", 0
    .ELSEIF rax == SPINNER_STYLE25
        lea rbx, szConSpinStyle25   ; ".", "-", "+", "*", "^", "*", "+", "-", 0
    .ELSEIF rax == SPINNER_STYLE26
        lea rbx, szConSpinStyle26   ; " ", " ", "'", "'", "*", "+", ".", '_',0
    .ELSEIF rax == SPINNER_STYLE26
        lea rbx, szConSpinStyle26   ; " ", " ", "'", "'", "*", "+", ".", '_',0
    .ELSEIF rax == SPINNER_STYLE26
        lea rbx, szConSpinStyle26   ; " ", " ", " ", "'", "'", "'", "*", "*", ".", '_',0
    .ELSEIF rax == SPINNER_STYLE27
        lea rbx, szConSpinStyle27   ; "`", "'", "~", "-", ".",0
    .ELSEIF rax == SPINNER_STYLE28
        lea rbx, szConSpinStyle28   ; "`", "'", "~", "-", ".", "-", "~", "'",0
    .ELSEIF rax == SPINNER_STYLE29
        lea rbx, szConSpinStyle29   ; "'", "~", "-", ".", "-", "~",0
    .ELSEIF rax == SPINNER_STYLE30
        lea rbx, szConSpinStyle30   ; "'", "~", "-", "_", "-", "~",0
    .ELSEIF rax == SPINNER_STYLE31
        lea rbx, szConSpinStyle31   ; "'", "~", "-", ".", "_", ".", "-", "~",0
    .ELSEIF rax == SPINNER_STYLE32
        lea rbx, szConSpinStyle32   ; ":", ".", ":", ".",0
    .ELSEIF rax == SPINNER_STYLE33
        lea rbx, szConSpinStyle33   ; ":", ".", ":", ".", ".", ":", ".", ":", ".",0
    .ELSEIF rax == SPINNER_STYLE34
        lea rbx, szConSpinStyle34   ; ".", " ", ".", " ",0
    .ELSEIF rax == SPINNER_STYLE35
        lea rbx, szConSpinStyle35   ; "*", " ", "*", " ",0
    .ELSEIF rax == SPINNER_STYLE36
        lea rbx, szConSpinStyle36   ; "o", " ", "o", " ",0
    .ELSEIF rax == SPINNER_STYLE37
        lea rbx, szConSpinStyle37   ; "o", " ", ".", " ", "o"," ", ".", " ", "O", " ", ".", " ", "O", " ", ".", " ",0
    .ELSEIF rax == SPINNER_STYLE38
        lea rbx, szConSpinStyle38   ; "O", " ", "~", " ", "O"," ", "~", " ",0
    .ELSEIF rax == SPINNER_STYLE39
        lea rbx, szConSpinStyle39   ; "#", "=",0
    .ELSEIF rax == SPINNER_STYLE40
        lea rbx, szConSpinStyle40   ; "#", " ", "="," ",0
    .ELSEIF rax == SPINNER_STYLE41
        lea rbx, szConSpinStyle41   ; "*", "o",0
    .ELSEIF rax == SPINNER_STYLE42
        lea rbx, szConSpinStyle42   ; "*", " ", "o"," ",0
    .ELSEIF rax == SPINNER_STYLE43
        lea rbx, szConSpinStyle43   ; "*", " ", "o"," ", ".", " ",0
    .ELSEIF rax == SPINNER_STYLE44
        lea rbx, szConSpinStyle44   ; "d", "|", "b",0
    .ELSEIF rax == SPINNER_STYLE45
        lea rbx, szConSpinStyle45   ; "-", "+", "=", "#",0
    .ELSEIF rax == SPINNER_STYLE46
        lea rbx, szConSpinStyle46   ; "-", "~", "=", "#", ">",0
    .ELSEIF rax == SPINNER_STYLE47
        lea rbx, szConSpinStyle47   ; " ", ".", ":", "-", "=", "+", "*", "#", "%", "@",0
    .ELSEIF rax == SPINNER_STYLE48
        lea rbx, szConSpinStyle48   ; " ", ".", ":", "-", "=", "+", "*", "#", "%", "@", "@", "%", "#", "*", "+", "=", "-", ":", ".", " ",0
    .ELSE
        lea rbx, szConSpinStyle1    ; '|', '/', '-', '\'
    .ENDIF
    
    mov lpszConSpinStyle, rbx
    Invoke lstrlen, lpszConSpinStyle
    mov qwMaxSpinStep, rax
    
    Invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hConOutput, rax
    
    ;--------------------------------------------------------------------------
    ; Check If Cursor Is Visable, Save That For Later
    ;--------------------------------------------------------------------------
    Invoke ConsoleCursorVisible
    mov bSpinnerCursorVisible, rax
    
    .IF bSpinnerCursorVisible == TRUE
        Invoke ConsoleCursorHide
    .ENDIF
    
    ;--------------------------------------------------------------------------
    ; Get Original Cursor Position & Calc Spinner Position
    ;--------------------------------------------------------------------------
    Invoke ConsoleGetPosition, Addr qwX, Addr qwY
    mov rax, qwX
    mov qwOriginalX, rax
    mov rax, qwY
    mov qwOriginalY, rax

    mov rax, qwX
    mov rbx, qwXoffset
    .IF sqword ptr rbx > 0
        add rax, rbx 
    .ELSE
        not rbx
        inc rbx
        sub rax, rbx
    .ENDIF
    mov qwSpinnerX, rax
    
    mov rax, qwY
    mov rbx, qwYoffset
    .IF sqword ptr rbx > 0
        add rax, rbx
    .ELSE
        not rbx
        inc rbx
        sub rax, rbx
    .ENDIF
    mov qwSpinnerY, rax
    
    .IF hQueueSpinner != NULL
        mov qwCurrentSpinStep, 0
        ;----------------------------------------------------------------------
        ; Read original character value at current console position for later
        ;----------------------------------------------------------------------
        Invoke ConsoleXYtoRowCol, qwSpinnerX, qwSpinnerY, Addr qwSpinRowCol
        Invoke ReadConsoleOutputCharacter, hConOutput, Addr szConSpinBuffer, 1, dword ptr qwSpinRowCol, Addr qwBytesRead
        
        ;----------------------------------------------------------------------
        ; Modify Existing Timer
        ;----------------------------------------------------------------------
        Invoke ChangeTimerQueueTimer, hQueueSpinner, hTimerSpinner, dword ptr qwTimeSpinStep, dword ptr qwTimeSpinStep
        
        mov bSpinnerActive, TRUE
        
    .ELSE
        
        Invoke CreateTimerQueue
        .IF rax != NULL
            mov hQueueSpinner, rax
            
            ;------------------------------------------------------------------
            ; Read original character value at current console position for later
            ;------------------------------------------------------------------
            Invoke ConsoleXYtoRowCol, qwSpinnerX, qwSpinnerY, Addr qwSpinRowCol
            Invoke ReadConsoleOutputCharacter, hConOutput, Addr szConSpinBuffer, 1, dword ptr qwSpinRowCol, Addr qwBytesRead
            
            ;------------------------------------------------------------------
            ; Create Timer
            ;------------------------------------------------------------------
            Invoke CreateTimerQueueTimer, Addr hTimerSpinner, hQueueSpinner, Addr ConsoleSpinnerProc, qwSpinRowCol, dword ptr qwTimeSpinStep, dword ptr qwTimeSpinStep, 0
            .IF rax == 0
                Invoke DeleteTimerQueueEx, hQueueSpinner, FALSE
                mov hQueueSpinner, NULL
                mov hTimerSpinner, NULL            
                mov rax, FALSE
            .ELSE
                mov bSpinnerActive, TRUE
                mov rax, TRUE
            .ENDIF
        .ELSE
            mov rax, FALSE
        .ENDIF
    .ENDIF
    
    ret
ConsoleSpinnerStart ENDP

ALIGN 8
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
ConsoleSpinnerStop PROC FRAME
    LOCAL hConOutput:QWORD
    LOCAL qwBytesWritten:QWORD
    LOCAL qwReturnVal:QWORD
    
    .IF hQueueSpinner != NULL
    
        ;----------------------------------------------------------------------
        ; Modify Existing Timer To Stop It
        ;----------------------------------------------------------------------
        Invoke ChangeTimerQueueTimer, hQueueSpinner, hTimerSpinner, 0FFFFFFEh, 0
        mov qwReturnVal, rax ; save return result
        mov qwCurrentSpinStep, 0
        
        ;----------------------------------------------------------------------
        ; Restore original character at original console position
        ;----------------------------------------------------------------------
        .IF bSpinnerActive == TRUE
            Invoke GetStdHandle, STD_OUTPUT_HANDLE
            mov hConOutput, rax
            Invoke ConsoleSetPosition, qwSpinnerX, qwSpinnerY
            Invoke WriteFile, hConOutput, Addr szConSpinBuffer, 1, Addr qwBytesWritten, NULL
            Invoke ConsoleSetPosition, qwOriginalX, qwOriginalY
            mov bSpinnerActive, FALSE
        .ENDIF
        
    .ELSE
        mov qwReturnVal, FALSE
    .ENDIF
    
    ;--------------------------------------------------------------------------
    ; Restore Cursor Visability
    ;--------------------------------------------------------------------------
    .IF bSpinnerCursorVisible == TRUE
        Invoke ConsoleCursorShow
    .ENDIF
    
    mov rax, qwReturnVal
    ret
ConsoleSpinnerStop ENDP

ALIGN 8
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
ConsoleSpinnerProc PROC FRAME USES RDI RSI lpParam:QWORD, TimerOrWaitFired:QWORD ; DOCASM_IGNORE
    LOCAL qwXpos:QWORD
    LOCAL qwYpos:QWORD
    LOCAL hConOutput:QWORD
    LOCAL qwBytesWritten:QWORD
    LOCAL szSpinChar[2]:BYTE

    .IF bSpinnerActive == TRUE
        
        Invoke GetStdHandle, STD_OUTPUT_HANDLE
        mov hConOutput, rax    
    
        Invoke ConsoleSetPosition, qwSpinnerX, qwSpinnerY
    
        lea rdi, szSpinChar
        mov rsi, lpszConSpinStyle
        add rsi, qwCurrentSpinStep
        movzx rax, byte ptr [rsi]
        mov byte ptr [rdi], al
        mov byte ptr [rdi+1], 0
    
    ;    .IF bSpinnerCursorVisible == TRUE
    ;        Invoke ConsoleCursorHide
    ;    .ENDIF
    
        Invoke WriteFile, hConOutput, Addr szSpinChar, 1, Addr qwBytesWritten, NULL

        inc qwCurrentSpinStep
        mov rax, qwCurrentSpinStep
        .IF rax == qwMaxSpinStep
            mov qwCurrentSpinStep, 0
        .ENDIF
    
        Invoke ConsoleSetPosition, qwOriginalX, qwOriginalY
        
    .ENDIF
    
;    .IF bSpinnerCursorVisible == TRUE
;        Invoke ConsoleCursorShow
;    .ENDIF
    
    ret
ConsoleSpinnerProc ENDP


END



