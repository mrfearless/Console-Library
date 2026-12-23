.686
.MMX
.XMM
.model flat, stdcall
option casemap :none

include windows.inc

include kernel32.inc
includelib kernel32.lib

include masm32.inc
includelib masm32.lib

include Console.inc


SWITCH_NAME_MAX_LENGTH      EQU 32
CMDLINE_MAX_SWITCHES        EQU 64
COMMAND_NAME_MAX_LENGTH     EQU 4
CMDLINE_MAX_COMMANDS        EQU 32

IFNDEF SWITCHDEF
SWITCHDEF                   STRUCT
    lpszSwitch              DB SWITCH_NAME_MAX_LENGTH DUP (0)
    dwSwitchID              DD 0
SWITCHDEF                   ENDS
ENDIF

IFNDEF COMMANDDEF
COMMANDDEF                  STRUCT
    lpszCommand             DB COMMAND_NAME_MAX_LENGTH DUP (0)
    dwCommandID             DD 0
COMMANDDEF                  ENDS
ENDIF

.DATA
CmdLineSwitchBuffer         DB SWITCH_NAME_MAX_LENGTH DUP (0)
RegisteredSwitchesTotal     DD 0
RegisteredSwitches          SWITCHDEF CMDLINE_MAX_SWITCHES DUP ({})

CmdLineCommandBuffer        DB COMMAND_NAME_MAX_LENGTH DUP (0)
RegisteredCommandsTotal     DD 0
RegisteredCommands          COMMANDDEF CMDLINE_MAX_COMMANDS DUP ({})


.CODE


ALIGN 4
;------------------------------------------------------------------------------
; ConsoleSwitchRegister
; 
; Register a switch for use with cmdline. / or - or --
;
; Parameters:
; 
; * lpszSwitch - pointer to string containing switch to register.
;
; * dwSwitchID - a constant value used to represent the switch later on.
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
ConsoleSwitchRegister PROC USES EBX lpszSwitch:DWORD, dwSwitchID:DWORD
    LOCAL ptrCurrentSwitchEntry:DWORD
    
    .IF lpszSwitch == NULL
        mov eax, FALSE
        ret
    .ENDIF
    Invoke lstrlen, lpszSwitch
    .IF eax == 0
        mov eax, FALSE
        ret
    .ELSEIF sdword ptr eax > SWITCH_NAME_MAX_LENGTH
        mov eax, FALSE
        ret
    .ENDIF
    
    mov ebx, lpszSwitch
    movzx eax, byte ptr [ebx]
    .IF !(al == '/' || al == '-')
        mov eax, FALSE
        ret
    .ENDIF
    
    mov eax, RegisteredSwitchesTotal
    .IF eax >= CMDLINE_MAX_SWITCHES
        mov eax, FALSE
        ret
    .ENDIF
    
    mov eax, RegisteredSwitchesTotal
    mov ebx, SIZEOF SWITCHDEF
    mul ebx
    lea ebx, RegisteredSwitches
    add eax, ebx
    mov ptrCurrentSwitchEntry, eax
    
    mov ebx, ptrCurrentSwitchEntry
    mov eax, lpszSwitch
    lea ebx, [ebx].SWITCHDEF.lpszSwitch
    Invoke lstrcpyn, ebx, eax, SWITCH_NAME_MAX_LENGTH

    mov ebx, ptrCurrentSwitchEntry
    mov eax, dwSwitchID
    mov [ebx].SWITCHDEF.dwSwitchID, eax
    
    inc RegisteredSwitchesTotal
    mov eax, TRUE
    
    ret
ConsoleSwitchRegister ENDP

ALIGN 4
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
; in eax the switch id if it is registered and matches or -1 otherwise.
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
;   TotalCmdLineParameters          DD 0
;   CmdLineParam                    DB 256 DUP (0)
;   SwitchHelp                      DB '/?',0
;
;   .code
;
;   Invoke ConsoleSwitchRegister, Addr SwitchHelp, SWITCH_HELP
;
;   Invoke GetCommandLine
;   Invoke ConsoleParseCmdLine, Addr CmdLineParameters
;   mov TotalCmdLineParameters, eax ; will be at least 1 as param 0 is name of exe
;
;   ; Get The 1st Parameter From All The Parameters
;   Invoke ConsoleCmdLineParam, Addr CmdLineParameters, 1, TotalCmdLineParameters, Addr CmdLineParam
;   
;   ; Get 1st Parameter Type
;   Invoke ConsoleCmdLineParamType, Addr CmdLineParameters, 1, TotalCmdLineParameters
;   .IF eax == CMDLINE_PARAM_TYPE_SWITCH
;       Invoke ConsoleSwitchID, Addr CmdLineParam, FALSE
;       .IF eax == SWITCH_HELP
;           mov eax, CL_HELP
;           ret
;       .ELSE
;           mov eax, CL_ERR_UNKNOWN_SWITCH
;           ret
;       .ENDIF
;   .ENDIF
;   
; See Also:
;
; ConsoleSwitchRegister, ConsoleCommandRegister, ConsoleCommandID, ConsoleParseCmdLine, ConsoleCmdLineParam, ConsoleCmdLineParamType
;
;------------------------------------------------------------------------------
ConsoleSwitchID PROC USES EBX lpszSwitch:DWORD, bCaseSensitive:DWORD
    LOCAL nCurrentSwitch:DWORD
    LOCAL ptrCurrentSwitchEntry:DWORD

    .IF lpszSwitch == NULL
        mov eax, -1
        ret
    .ENDIF
    Invoke lstrlen, lpszSwitch
    .IF eax == 0
        mov eax, -1
        ret
    .ENDIF
    
    lea eax, RegisteredSwitches
    mov ptrCurrentSwitchEntry, eax
    
    mov eax, 0
    mov nCurrentSwitch, 0
    .WHILE eax < RegisteredSwitchesTotal
        mov ebx, ptrCurrentSwitchEntry
        
        mov eax, lpszSwitch
        lea ebx, [ebx].SWITCHDEF.lpszSwitch        
        .IF bCaseSensitive == FALSE
            Invoke lstrcmpi, eax, ebx
            ;Invoke SwitchCmpI, eax, ebx
            .IF eax == 0 ; match
                mov ebx, ptrCurrentSwitchEntry
                mov eax, [ebx].SWITCHDEF.dwSwitchID
                ret
            .ELSE
                ; continue and try next entry
            .ENDIF                       
        .ELSE ; Case Sensitive Compare
            Invoke lstrcmp, eax, ebx
            ;Invoke szCmp, eax, ebx
            .IF eax == 0 ; no match
                ; continue and try next entry
            .ELSE
                mov ebx, ptrCurrentSwitchEntry
                mov eax, [ebx].SWITCHDEF.dwSwitchID
                ret
            .ENDIF
        .ENDIF

        add ptrCurrentSwitchEntry, SIZEOF SWITCHDEF
        inc nCurrentSwitch
        mov eax, nCurrentSwitch
    .ENDW
    
    mov eax, -1
    ret
ConsoleSwitchID ENDP



END
