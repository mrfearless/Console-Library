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

include UASM64.inc
includelib UASM64.lib


SWITCH_NAME_MAX_LENGTH      EQU 32
CMDLINE_MAX_SWITCHES        EQU 64
COMMAND_NAME_MAX_LENGTH     EQU 4
CMDLINE_MAX_COMMANDS        EQU 32

IFNDEF SWITCHDEF
SWITCHDEF                   STRUCT
    lpszSwitch              DB SWITCH_NAME_MAX_LENGTH DUP (0)
    qwSwitchID              DQ 0
SWITCHDEF                   ENDS
ENDIF

IFNDEF COMMANDDEF
COMMANDDEF                  STRUCT
    lpszCommand             DB COMMAND_NAME_MAX_LENGTH DUP (0)
    qwCommandID             DQ 0
COMMANDDEF                  ENDS
ENDIF

.DATA
CmdLineSwitchBuffer         DB SWITCH_NAME_MAX_LENGTH DUP (0)
RegisteredSwitchesTotal     DQ 0
RegisteredSwitches          SWITCHDEF CMDLINE_MAX_SWITCHES DUP ({})

CmdLineCommandBuffer        DB COMMAND_NAME_MAX_LENGTH DUP (0)
RegisteredCommandsTotal     DQ 0
RegisteredCommands          COMMANDDEF CMDLINE_MAX_COMMANDS DUP ({})


.CODE


ALIGN 8
;------------------------------------------------------------------------------
; ConsoleCommandRegister
; 
; Register a command for use with cmdline. (no / or - or --)
;
; Parameters:
; 
; * lpszCommand - pointer to string containing command to register.
;
; * qwCommandID - a constant value used to represent the command later on.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .const
;   COMMAND_COMPRESS                EQU 0
;
;   .data
;   szCompress                      DB 'c',0
;
;   .code
;
;   Invoke ConsoleCommandRegister, Addr szCompress, COMMAND_COMPRESS
;
; See Also:
;
; ConsoleCommandID, ConsoleSwitchRegister, ConsoleSwitchID, ConsoleParseCmdLine, ConsoleCmdLineParam, ConsoleCmdLineParamType
;
;------------------------------------------------------------------------------
ConsoleCommandRegister PROC FRAME USES RBX lpszCommand:QWORD, qwCommandID:QWORD
    LOCAL ptrCurrentCmdEntry:QWORD
    
    .IF lpszCommand == NULL
        mov rax, FALSE
        ret
    .ENDIF
    Invoke String_Length, lpszCommand
    .IF rax == 0
        mov rax, FALSE
        ret
    .ELSEIF sqword ptr rax > COMMAND_NAME_MAX_LENGTH
        mov rax, FALSE
        ret
    .ENDIF
    
    mov rbx, lpszCommand
    movzx rax, byte ptr [rbx]
    .IF (al == '/' || al == '-')
        mov rax, FALSE
        ret
    .ENDIF
    
    mov rax, RegisteredCommandsTotal
    .IF rax >= CMDLINE_MAX_COMMANDS
        mov rax, FALSE
        ret
    .ENDIF
    
    mov rax, RegisteredCommandsTotal
    mov rbx, SIZEOF COMMANDDEF
    mul rbx
    lea rbx, RegisteredCommands
    add rax, rbx
    mov ptrCurrentCmdEntry, rax
        
    mov rbx, ptrCurrentCmdEntry
    mov rax, lpszCommand
    lea rbx, [rbx].COMMANDDEF.lpszCommand
    Invoke lstrcpyn, rbx, rax, COMMAND_NAME_MAX_LENGTH

    mov rbx, ptrCurrentCmdEntry
    mov rax, qwCommandID
    mov [rbx].COMMANDDEF.qwCommandID, rax
    
    inc RegisteredCommandsTotal
    mov rax, TRUE
    
    ret
ConsoleCommandRegister ENDP

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleCommandID
; 
; Checks if a potential command is registered, and if so, returns its id.
;
; Parameters:
; 
; * lpszCommand - pointer to string containing potential command to check for.
;
; * bCaseSensitive - if the comparison check for the command is case sensitive.
; 
; Returns:
; 
; in rax the command id if it is registered and matches or -1 otherwise.
;
; Examples:
;
;   .const
;   COMMAND_COMPRESS                EQU 0
;   CL_COMPRESS                     EQU 0
;   CL_ERR_UNKNOWN_COMMAND          EQU -2 ; User provided a <X> command that wasnt recognised
;
;   .data
;   CmdLineParameters               DB 1024 DUP (0)
;   TotalCmdLineParameters          DQ 0
;   CmdLineParam                    DB 256 DUP (0)
;   szCompress                      DB 'c',0
;
;   .code
;
;   Invoke ConsoleCommandRegister, Addr szCompress, COMMAND_COMPRESS
;
;   Invoke GetCommandLine
;   Invoke ConsoleParseCmdLine, Addr CmdLineParameters
;   mov TotalCmdLineParameters, rax ; will be at least 1 as param 0 is name of exe
;
;   ; Get The 1st Parameter From All The Parameters
;   Invoke ConsoleCmdLineParam, Addr CmdLineParameters, 1, TotalCmdLineParameters, Addr CmdLineParam
;   
;   ; Get 1st Parameter Type
;   Invoke ConsoleCmdLineParamType, Addr CmdLineParameters, 1, TotalCmdLineParameters
;   .IF rax == CMDLINE_PARAM_TYPE_COMMAND
;       Invoke ConsoleCommandID, Addr CmdLineParam, FALSE
;       .IF rax == COMMAND_COMPRESS
;           mov rax, CL_COMPRESS
;           ret
;       .ELSE
;           mov rax, CL_ERR_UNKNOWN_COMMAND
;           ret
;       .ENDIF
;   .ENDIF
;   
; See Also:
;
; ConsoleCommandRegister, ConsoleSwitchRegister, ConsoleSwitchID, ConsoleParseCmdLine, ConsoleCmdLineParam, ConsoleCmdLineParamType
;
;------------------------------------------------------------------------------
ConsoleCommandID PROC FRAME USES RBX lpszCommand:QWORD, bCaseSensitive:QWORD
    LOCAL nCurrentCmd:QWORD
    LOCAL ptrCurrentCmdEntry:QWORD

    .IF lpszCommand == NULL
        mov rax, -1
        ret
    .ENDIF
    Invoke String_Length, lpszCommand
    .IF rax == 0
        mov rax, -1
        ret
    .ENDIF

    lea rax, RegisteredCommands
    mov ptrCurrentCmdEntry, rax
    
    mov rax, 0
    mov nCurrentCmd, 0
    .WHILE rax < RegisteredCommandsTotal
        mov rbx, ptrCurrentCmdEntry
        
        mov rax, lpszCommand
        lea rbx, [rbx].COMMANDDEF.lpszCommand
        .IF bCaseSensitive == FALSE
            Invoke String_CompareI, rax, rbx
           .IF rax == 0 ; match
                mov rbx, ptrCurrentCmdEntry
                mov rax, [rbx].COMMANDDEF.qwCommandID
                ret
            .ELSE
                ; continue and try next entry
            .ENDIF                       
        .ELSE
            Invoke String_Compare, rax, rbx
            .IF rax == 0 ; no match
                ; continue and try next entry
            .ELSE
                mov rbx, ptrCurrentCmdEntry
                mov rax, [rbx].COMMANDDEF.qwCommandID
                ret
            .ENDIF            
        .ENDIF
        
        add ptrCurrentCmdEntry, SIZEOF COMMANDDEF
        inc nCurrentCmd
        mov rax, nCurrentCmd
    .ENDW
    
    mov rax, -1
    ret
ConsoleCommandID ENDP


END
