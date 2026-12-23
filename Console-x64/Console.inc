;==============================================================================
;
; Console Library x64 v1.0.0.1
;
; github.com/mrfearless
;
;==============================================================================

;------------------------------------------------------------------------------
; Console Prototypes
;------------------------------------------------------------------------------

ConsoleStdOut           PROTO lpszConText:QWORD
ConsoleStdOutW          PROTO lpszConWideText:QWORD

ConsoleText             PROTO lpszConText:QWORD
ConsoleTextW            PROTO lpszConWideText:QWORD

ConsoleStdOutColor      PROTO lpszConText:QWORD, Color:QWORD
ConsoleStdOutColorW     PROTO lpszConWideText:QWORD, Color:QWORD

ConsoleTextColor        PROTO lpszConText:QWORD, Color:QWORD
ConsoleTextColorW       PROTO lpszConWideText:QWORD, Color:QWORD

ConsoleStdIn            PROTO lpszConInputBuffer:QWORD, qwSizeConInputBuffer:QWORD
ConsoleStdInW           PROTO lpszConWideInputBuffer:QWORD, qwSizeConWideInputBuffer:QWORD

ConsoleStdErr           PROTO lpszErrText:QWORD
ConsoleError            PROTO lpszErrText:QWORD

ConsoleClearScreen      PROTO
ConsoleCls              PROTO

ConsolePause            PROTO qwConMsgType:QWORD
ConsoleSendEnterKey     PROTO

ConsoleCursorShow       PROTO
ConsoleCursorHide       PROTO
ConsoleCursorVisible    PROTO

ConsoleGetTitle         PROTO lpszConTitle:QWORD, qwSizeConTitle:QWORD
ConsoleSetTitle         PROTO lpszConTitle:QWORD

ConsoleGetPosition      PROTO lpqwXpos:QWORD, lpqwYpos:QWORD
ConsoleSetPosition      PROTO qwXpos:QWORD, qwYpos:QWORD
ConsoleXYtoRowCol       PROTO qwXpos:QWORD, qwYpos:QWORD, lpqwRowCol:QWORD
ConsoleRowColtoXY       PROTO qwRowCol:QWORD, lpqwXpos:QWORD, lpqwYpos:QWORD

ConsoleSetIcon          PROTO IcoResID:QWORD

ConsoleSpinnerStart     PROTO qwSpinStyle:QWORD, qwSpinSpeed:QWORD, qwXoffset:QWORD, qwYoffset:QWORD
ConsoleSpinnerStop      PROTO

ConsoleStarted          PROTO
ConsoleAlloc            TEXTEQU <AllocConsole>
ConsoleAttach           PROTO
ConsoleAttachProcess    PROTO qwProcessID:QWORD
ConsoleFree             PROTO

ConsoleParseCmdLine     PROTO qwParametersArray:QWORD
ConsoleCmdLineParam     PROTO qwParametersArray:QWORD, qwParameterToFetch:QWORD, qwTotalParameters:QWORD, lpszReturnedParameter:QWORD
ConsoleCmdLineParamType PROTO qwParametersArray:QWORD, qwParameterToFetch:QWORD, qwTotalParameters:QWORD

ConsoleSwitchRegister   PROTO lpszSwitch:QWORD, qwSwitchID:QWORD
ConsoleSwitchID         PROTO lpszSwitch:QWORD, bCaseSensitive:QWORD

ConsoleCommandRegister  PROTO lpszCommand:QWORD, qwCommandID:QWORD
ConsoleCommandID        PROTO lpszCommand:QWORD, bCaseSensitive:QWORD


.CONST
;------------------------------------------------------------------------------
; Console Constants
;------------------------------------------------------------------------------

;ConsolePause bConMsgType:
CON_PAUSE_NO_MSG            EQU 0
CON_PAUSE_ANY_KEY_CONTINUE  EQU 1
CON_PAUSE_ANY_KEY_EXIT      EQU 2

;ConsoleCmdLineParamType return values:
CMDLINE_PARAM_TYPE_ERROR    EQU -1  ;
CMDLINE_PARAM_TYPE_UNKNOWN  EQU 0   ;
CMDLINE_PARAM_TYPE_SWITCH   EQU 1   ; /? /Q
CMDLINE_PARAM_TYPE_COMMAND  EQU 2   ; Xa C
CMDLINE_PARAM_TYPE_FILESPEC EQU 3   ; *.*, <filename>.*, *.<ext>
CMDLINE_PARAM_TYPE_FILENAME EQU 4   ; <filename.ext>
CMDLINE_PARAM_TYPE_FOLDER   EQU 5   ; C:\Windows, .\MyFolder, ..\OtherFolder

; Colors for ConsoleStdOutColor
FOREGROUND_BLUE             EQU 1h
FOREGROUND_GREEN            EQU 2h
FOREGROUND_RED              EQU 4h
FOREGROUND_INTENSITY        EQU 8h

FOREGROUND_WHITE            EQU (FOREGROUND_RED or FOREGROUND_BLUE or FOREGROUND_GREEN)
FOREGROUND_YELLOW           EQU (FOREGROUND_RED or FOREGROUND_GREEN)
FOREGROUND_CYAN             EQU (FOREGROUND_BLUE or FOREGROUND_GREEN)
FOREGROUND_MAGENTA          EQU (FOREGROUND_RED or FOREGROUND_BLUE)
FOREGROUND_BLACK            EQU 0

FOREGROUND_INTENSE_RED      EQU (FOREGROUND_RED or FOREGROUND_INTENSITY)
FOREGROUND_INTENSE_GREEN    EQU (FOREGROUND_GREEN or FOREGROUND_INTENSITY)
FOREGROUND_INTENSE_BLUE     EQU (FOREGROUND_BLUE or FOREGROUND_INTENSITY)
FOREGROUND_INTENSE_WHITE    EQU (FOREGROUND_WHITE or FOREGROUND_INTENSITY)
FOREGROUND_INTENSE_YELLOW   EQU (FOREGROUND_YELLOW or FOREGROUND_INTENSITY)
FOREGROUND_INTENSE_CYAN     EQU (FOREGROUND_CYAN or FOREGROUND_INTENSITY)
FOREGROUND_INTENSE_MAGENTA  EQU (FOREGROUND_MAGENTA or FOREGROUND_INTENSITY)

BACKGROUND_BLUE             EQU 10h
BACKGROUND_GREEN            EQU 20h
BACKGROUND_RED              EQU 40h
BACKGROUND_INTENSITY        EQU 80h

BACKGROUND_WHITE            EQU (BACKGROUND_RED or BACKGROUND_BLUE or BACKGROUND_GREEN)
BACKGROUND_YELLOW           EQU (BACKGROUND_RED or BACKGROUND_GREEN)
BACKGROUND_CYAN             EQU (BACKGROUND_BLUE or BACKGROUND_GREEN)
BACKGROUND_MAGENTA          EQU (BACKGROUND_RED or BACKGROUND_BLUE)
BACKGROUND_BLACK            EQU 0

BACKGROUND_INTENSE_RED      EQU (BACKGROUND_RED or BACKGROUND_INTENSITY)
BACKGROUND_INTENSE_GREEN    EQU (BACKGROUND_GREEN or BACKGROUND_INTENSITY)
BACKGROUND_INTENSE_BLUE     EQU (BACKGROUND_BLUE or BACKGROUND_INTENSITY)
BACKGROUND_INTENSE_WHITE    EQU (BACKGROUND_WHITE or BACKGROUND_INTENSITY)
BACKGROUND_INTENSE_YELLOW   EQU (BACKGROUND_YELLOW or BACKGROUND_INTENSITY)
BACKGROUND_INTENSE_CYAN     EQU (BACKGROUND_CYAN or BACKGROUND_INTENSITY)
BACKGROUND_INTENSE_MAGENTA  EQU (BACKGROUND_MAGENTA or BACKGROUND_INTENSITY)

SPINNER_STYLE1              EQU 0   ; |/-\          Classic Spinner
SPINNER_STYLE2              EQU 1   ; ^>v<          Spinning Arrows
SPINNER_STYLE3              EQU 2   ; +x
SPINNER_STYLE4              EQU 3   ; .oOo          Balloon 1
SPINNER_STYLE5              EQU 4   ; ..ooOOoo      Balloon 2
SPINNER_STYLE6              EQU 5   ; _-^-
SPINNER_STYLE7              EQU 6   ; .-^-0
SPINNER_STYLE8              EQU 7   ; _-^-v
SPINNER_STYLE9              EQU 8   ; .-^-v
SPINNER_STYLE10             EQU 9   ; -^-v          Spinning V
SPINNER_STYLE11             EQU 10  ; _.oOo.        Bouncing Ball
SPINNER_STYLE12             EQU 11  ; ({|})         Wiggly Line
SPINNER_STYLE13             EQU 12  ; |.!'!         
SPINNER_STYLE14             EQU 13  ; .!'!
SPINNER_STYLE15             EQU 14  ; .:':
SPINNER_STYLE16             EQU 15  ; .'
SPINNER_STYLE17             EQU 16  ; .-'-
SPINNER_STYLE18             EQU 17  ; _.-'-.
SPINNER_STYLE19             EQU 18  ; <|>
SPINNER_STYLE20             EQU 19  ; .-\|/-        Wiper 1
SPINNER_STYLE21             EQU 20  ; .-\|/-.-/|\   Wiper 2
SPINNER_STYLE22             EQU 21  ; .-+T+-    
SPINNER_STYLE23             EQU 22  ; .-+^+-
SPINNER_STYLE24             EQU 23  ; .-+*+-
SPINNER_STYLE25             EQU 24  ; .-+*^*+-
SPINNER_STYLE26             EQU 25  ;   '''**._     Water Drip
SPINNER_STYLE27             EQU 26  ; `'~-.
SPINNER_STYLE28             EQU 27  ; `'~-.-~'
SPINNER_STYLE29             EQU 28  ; '~-.-~
SPINNER_STYLE30             EQU 29  ; '~-_-~
SPINNER_STYLE31             EQU 30  ; '~-._.-~
SPINNER_STYLE32             EQU 31  ; :.:.
SPINNER_STYLE33             EQU 32  ; :.:..:.:.
SPINNER_STYLE34             EQU 33  ; ". . "
SPINNER_STYLE35             EQU 34  ; "* * "
SPINNER_STYLE36             EQU 35  ; "o o "
SPINNER_STYLE37             EQU 36  ; "o . o . O . O . "
SPINNER_STYLE38             EQU 37  ; "O ~ O ~ "
SPINNER_STYLE39             EQU 38  ; #=
SPINNER_STYLE40             EQU 39  ; "# = "
SPINNER_STYLE41             EQU 40  ; *o
SPINNER_STYLE42             EQU 41  ; "* o "
SPINNER_STYLE43             EQU 42  ; "* o . "
SPINNER_STYLE44             EQU 43  ; d|b
SPINNER_STYLE45             EQU 44  ; -+=#
SPINNER_STYLE46             EQU 45  ; -~=#>
SPINNER_STYLE47             EQU 46  ; " .:-=+*#%@"
SPINNER_STYLE48             EQU 47  ; " .:-=+*#%@@%#*+=-:. "

SPINNER_CLASSIC             EQU SPINNER_STYLE1
SPINNER_ARROWS              EQU SPINNER_STYLE2
SPINNER_BASIC               EQU SPINNER_STYLE3
SPINNER_BALLOON1            EQU SPINNER_STYLE4
SPINNER_BALLOON2            EQU SPINNER_STYLE5
SPINNER_SPINNINGV           EQU SPINNER_STYLE10
SPINNER_BOUNCEBALL          EQU SPINNER_STYLE11
SPINNER_WIGGLYLINE          EQU SPINNER_STYLE12
SPINNER_WIPER1              EQU SPINNER_STYLE20
SPINNER_WIPER2              EQU SPINNER_STYLE21
SPINNER_WATERDRIP           EQU SPINNER_STYLE26



