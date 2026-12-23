.. _ConsoleCommandID:

================
ConsoleCommandID
================

Checks if a potential command is registered, and if so, returns its id.

::

   ConsoleCommandID PROTO lpszCommand:DWORD, bCaseSensitive:DWORD


**Parameters**

* ``lpszCommand`` - pointer to string containing potential command to check for.

* ``bCaseSensitive`` - if the comparison check for the command is case sensitive.



**Returns**

in eax the command id if it is registered and matches or -1 otherwise.



**Examples**

::


   .const
   COMMAND_COMPRESS                EQU 0
   CL_COMPRESS                     EQU 0
   CL_ERR_UNKNOWN_COMMAND          EQU -2 ; User provided a <X> command that wasnt recognised

   .data
   CmdLineParameters               DB 1024 DUP (0)
   TotalCmdLineParameters          DD 0
   CmdLineParam                    DB 256 DUP (0)
   szCompress                      DB 'c',0

   .code

   Invoke ConsoleCommandRegister, Addr szCompress, COMMAND_COMPRESS

   Invoke GetCommandLine
   Invoke ConsoleParseCmdLine, Addr CmdLineParameters
   mov TotalCmdLineParameters, eax ; will be at least 1 as param 0 is name of exe

   ; Get The 1st Parameter From All The Parameters
   Invoke ConsoleCmdLineParam, Addr CmdLineParameters, 1, TotalCmdLineParameters, Addr CmdLineParam
   
   ; Get 1st Parameter Type
   Invoke ConsoleCmdLineParamType, Addr CmdLineParameters, 1, TotalCmdLineParameters
   .IF eax == CMDLINE_PARAM_TYPE_COMMAND
       Invoke ConsoleCommandID, Addr CmdLineParam, FALSE
       .IF eax == COMMAND_COMPRESS
           mov eax, CL_COMPRESS
           ret
       .ELSE
           mov eax, CL_ERR_UNKNOWN_COMMAND
           ret
       .ENDIF
   .ENDIF
   



**See Also**

:ref:`ConsoleCommandRegister<ConsoleCommandRegister>`, :ref:`ConsoleSwitchRegister<ConsoleSwitchRegister>`, :ref:`ConsoleSwitchID<ConsoleSwitchID>`, :ref:`ConsoleParseCmdLine<ConsoleParseCmdLine>`, :ref:`ConsoleCmdLineParam<ConsoleCmdLineParam>`, :ref:`ConsoleCmdLineParamType<ConsoleCmdLineParamType>`

