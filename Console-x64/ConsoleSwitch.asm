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
; ConsoleSwitchRegister
; 
; Register a switch for use with cmdline. / or - or --
;
; Parameters:
; 
; * lpszSwitch - pointer to string containing switch to register.
;
; * qwSwitchID - a constant value used to represent the switch later on.
; 
; Returns:
; 
; TRUE if successful, or FALSE otherwise.
;
; Examples:
;
;   .const
;   SWITCH_HELP                     EQU 0 ; /? -? --? help switch
;
;   .data
;   SwitchHelp                      DB '/?',0
;
;   .code
;
;   Invoke ConsoleSwitchRegister, Addr SwitchHelp, SWITCH_HELP
;
; See Also:
;
; ConsoleSwitchID, ConsoleCommandRegister, ConsoleCommandID, ConsoleParseCmdLine, ConsoleCmdLineParam, ConsoleCmdLineParamType
;
;------------------------------------------------------------------------------
ConsoleSwitchRegister PROC FRAME USES RBX lpszSwitch:QWORD, qwSwitchID:QWORD
    LOCAL ptrCurrentSwitchEntry:QWORD
    
    .IF lpszSwitch == NULL
        mov rax, FALSE
        ret
    .ENDIF
    Invoke String_Length, lpszSwitch
    .IF rax == 0
        mov rax, FALSE
        ret
    .ELSEIF sqword ptr rax > SWITCH_NAME_MAX_LENGTH
        mov rax, FALSE
        ret
    .ENDIF
    
    mov rbx, lpszSwitch
    movzx rax, byte ptr [rbx]
    .IF !(al == '/' || al == '-')
        mov rax, FALSE
        ret
    .ENDIF
    
    mov rax, RegisteredSwitchesTotal
    .IF rax >= CMDLINE_MAX_SWITCHES
        mov rax, FALSE
        ret
    .ENDIF
    
    mov rax, RegisteredSwitchesTotal
    mov rbx, SIZEOF SWITCHDEF
    mul rbx
    lea rbx, RegisteredSwitches
    add rax, rbx
    mov ptrCurrentSwitchEntry, rax
    
    mov rbx, ptrCurrentSwitchEntry
    mov rax, lpszSwitch
    lea rbx, [rbx].SWITCHDEF.lpszSwitch
    Invoke lstrcpyn, rbx, rax, SWITCH_NAME_MAX_LENGTH

    mov rbx, ptrCurrentSwitchEntry
    mov rax, qwSwitchID
    mov [rbx].SWITCHDEF.qwSwitchID, rax
    
    inc RegisteredSwitchesTotal
    mov rax, TRUE
    
    ret
ConsoleSwitchRegister ENDP

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleSwitchID
; 
; Checks if a potential switch is registered, and if so, returns its id.
;
; Parameters:
; 
; * lpszSwitch - pointer to string containing potential switch to check for.
;
; * bCaseSensitive - if the comparison check for the switch is case sensitive.
; 
; Returns:
; 
; in rax the switch id if it is registered and matches or -1 otherwise.
;
; Examples:
;
;   .const
;   SWITCH_HELP                     EQU 0 ; /? -? --? help switch
;   CL_HELP                         EQU 0 
;   CL_ERR_UNKNOWN_SWITCH           EQU -1 ; User provided a /<X> or -<X> switch that wasnt recognised
;
;   .data
;   CmdLineParameters               DB 1024 DUP (0)
;   TotalCmdLineParameters          DQ 0
;   CmdLineParam                    DB 256 DUP (0)
;   SwitchHelp                      DB '/?',0
;
;   .code
;
;   Invoke ConsoleSwitchRegister, Addr SwitchHelp, SWITCH_HELP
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
;   .IF rax == CMDLINE_PARAM_TYPE_SWITCH
;       Invoke ConsoleSwitchID, Addr CmdLineParam, FALSE
;       .IF rax == SWITCH_HELP
;           mov rax, CL_HELP
;           ret
;       .ELSE
;           mov rax, CL_ERR_UNKNOWN_SWITCH
;           ret
;       .ENDIF
;   .ENDIF
;  
; See Also:
;
; ConsoleSwitchRegister, ConsoleCommandRegister, ConsoleCommandID, ConsoleParseCmdLine, ConsoleCmdLineParam, ConsoleCmdLineParamType
;
;------------------------------------------------------------------------------
ConsoleSwitchID PROC FRAME USES RBX lpszSwitch:QWORD, bCaseSensitive:QWORD
    LOCAL nCurrentSwitch:QWORD
    LOCAL ptrCurrentSwitchEntry:QWORD

    .IF lpszSwitch == NULL
        mov rax, -1
        ret
    .ENDIF
    Invoke String_Length, lpszSwitch
    .IF rax == 0
        mov rax, -1
        ret
    .ENDIF
    
    lea rax, RegisteredSwitches
    mov ptrCurrentSwitchEntry, rax
    
    mov rax, 0
    mov nCurrentSwitch, 0
    .WHILE rax < RegisteredSwitchesTotal
        mov rbx, ptrCurrentSwitchEntry
        
        mov rax, lpszSwitch
        lea rbx, [rbx].SWITCHDEF.lpszSwitch        
        .IF bCaseSensitive == FALSE
            Invoke String_CompareI, rax, rbx
           .IF rax == 0 ; match
                mov rbx, ptrCurrentSwitchEntry
                mov rax, [rbx].SWITCHDEF.qwSwitchID
                ret
            .ELSE
                ; continue and try next entry
            .ENDIF                       
        .ELSE
            Invoke String_Compare, rax, rbx
            .IF rax == 0 ; no match
                ; continue and try next entry
            .ELSE
                mov rbx, ptrCurrentSwitchEntry
                mov rax, [rbx].SWITCHDEF.qwSwitchID
                ret
            .ENDIF
        .ENDIF

        add ptrCurrentSwitchEntry, SIZEOF SWITCHDEF
        inc nCurrentSwitch
        mov rax, nCurrentSwitch
    .ENDW
    
    mov rax, -1
    ret
ConsoleSwitchID ENDP

END

