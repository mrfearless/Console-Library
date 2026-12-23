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
; ConsoleCommandRegister
; 
; Register a command for use with cmdline. (no / or - or --)
;
; Parameters:
; 
; * lpszCommand - pointer to string containing command to register.
;
; * dwCommandID - a constant value used to represent the command later on.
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
ConsoleCommandRegister PROC USES EBX lpszCommand:DWORD, dwCommandID:DWORD
    LOCAL ptrCurrentCmdEntry:DWORD
    
    .IF lpszCommand == NULL
        mov eax, FALSE
        ret
    .ENDIF
    Invoke lstrlen, lpszCommand
    .IF eax == 0
        mov eax, FALSE
        ret
    .ELSEIF sdword ptr eax > COMMAND_NAME_MAX_LENGTH
        mov eax, FALSE
        ret
    .ENDIF
    
    mov ebx, lpszCommand
    movzx eax, byte ptr [ebx]
    .IF (al == '/' || al == '-')
        mov eax, FALSE
        ret
    .ENDIF
    
    mov eax, RegisteredCommandsTotal
    .IF eax >= CMDLINE_MAX_COMMANDS
        mov eax, FALSE
        ret
    .ENDIF
    
    mov eax, RegisteredCommandsTotal
    mov ebx, SIZEOF COMMANDDEF
    mul ebx
    lea ebx, RegisteredCommands
    add eax, ebx
    mov ptrCurrentCmdEntry, eax
        
    mov ebx, ptrCurrentCmdEntry
    mov eax, lpszCommand
    lea ebx, [ebx].COMMANDDEF.lpszCommand
    Invoke lstrcpyn, ebx, eax, COMMAND_NAME_MAX_LENGTH

    mov ebx, ptrCurrentCmdEntry
    mov eax, dwCommandID
    mov [ebx].COMMANDDEF.dwCommandID, eax
    
    inc RegisteredCommandsTotal
    mov eax, TRUE
    
    ret
ConsoleCommandRegister ENDP

ALIGN 4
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
; in eax the command id if it is registered and matches or -1 otherwise.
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
;   TotalCmdLineParameters          DD 0
;   CmdLineParam                    DB 256 DUP (0)
;   szCompress                      DB 'c',0
;
;   .code
;
;   Invoke ConsoleCommandRegister, Addr szCompress, COMMAND_COMPRESS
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
;   .IF eax == CMDLINE_PARAM_TYPE_COMMAND
;       Invoke ConsoleCommandID, Addr CmdLineParam, FALSE
;       .IF eax == COMMAND_COMPRESS
;           mov eax, CL_COMPRESS
;           ret
;       .ELSE
;           mov eax, CL_ERR_UNKNOWN_COMMAND
;           ret
;       .ENDIF
;   .ENDIF
;   
; See Also:
;
; ConsoleCommandRegister, ConsoleSwitchRegister, ConsoleSwitchID, ConsoleParseCmdLine, ConsoleCmdLineParam, ConsoleCmdLineParamType
;
;------------------------------------------------------------------------------
ConsoleCommandID PROC USES EBX lpszCommand:DWORD, bCaseSensitive:DWORD
    LOCAL nCurrentCmd:DWORD
    LOCAL ptrCurrentCmdEntry:DWORD

    .IF lpszCommand == NULL
        mov eax, -1
        ret
    .ENDIF
    Invoke lstrlen, lpszCommand
    .IF eax == 0
        mov eax, -1
        ret
    .ENDIF

    lea eax, RegisteredCommands
    mov ptrCurrentCmdEntry, eax
    
    mov eax, 0
    mov nCurrentCmd, 0
    .WHILE eax < RegisteredCommandsTotal
        mov ebx, ptrCurrentCmdEntry
        
        mov eax, lpszCommand
        lea ebx, [ebx].COMMANDDEF.lpszCommand
        .IF bCaseSensitive == FALSE
            Invoke lstrcmpi, eax, ebx
            ;Invoke RegisterCmpI, eax, ebx
            .IF eax == 0 ; match
                mov ebx, ptrCurrentCmdEntry
                mov eax, [ebx].COMMANDDEF.dwCommandID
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
                mov ebx, ptrCurrentCmdEntry
                mov eax, [ebx].COMMANDDEF.dwCommandID
                ret
            .ENDIF            
        .ENDIF
        
        add ptrCurrentCmdEntry, SIZEOF COMMANDDEF
        inc nCurrentCmd
        mov eax, nCurrentCmd
    .ENDW
    
    mov eax, -1
    ret
ConsoleCommandID ENDP


END
