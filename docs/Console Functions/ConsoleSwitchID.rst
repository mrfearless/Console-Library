.. _ConsoleSwitchID:

===============
ConsoleSwitchID
===============

Checks if a potential switch is registered, and if so, returns its id.

::

   ConsoleSwitchID PROTO lpszSwitch:DWORD, bCaseSensitive:DWORD


**Parameters**

* ``lpszSwitch`` - pointer to string containing potential switch to check for.

* ``bCaseSensitive`` - if the comparison check for the switch is case sensitive.



**Returns**

in eax the switch id if it is registered and matches or -1 otherwise.



**Examples**

::


   .const
   SWITCH_HELP                     EQU 0 ; /? -? --? help switch
   CL_HELP                         EQU 0 
   CL_ERR_UNKNOWN_SWITCH           EQU -1 ; User provided a /<X> or -<X> switch that wasnt recognised

   .data
   CmdLineParameters               DB 1024 DUP (0)
   TotalCmdLineParameters          DD 0
   CmdLineParam                    DB 256 DUP (0)
   SwitchHelp                      DB '/?',0

   .code

   Invoke ConsoleSwitchRegister, Addr SwitchHelp, SWITCH_HELP

   Invoke GetCommandLine
   Invoke ConsoleParseCmdLine, Addr CmdLineParameters
   mov TotalCmdLineParameters, eax ; will be at least 1 as param 0 is name of exe

   ; Get The 1st Parameter From All The Parameters
   Invoke ConsoleCmdLineParam, Addr CmdLineParameters, 1, TotalCmdLineParameters, Addr CmdLineParam
   
   ; Get 1st Parameter Type
   Invoke ConsoleCmdLineParamType, Addr CmdLineParameters, 1, TotalCmdLineParameters
   .IF eax == CMDLINE_PARAM_TYPE_SWITCH
       Invoke ConsoleSwitchID, Addr CmdLineParam, FALSE
       .IF eax == SWITCH_HELP
           mov eax, CL_HELP
           ret
       .ELSE
           mov eax, CL_ERR_UNKNOWN_SWITCH
           ret
       .ENDIF
   .ENDIF
   



**See Also**

:ref:`ConsoleSwitchRegister<ConsoleSwitchRegister>`, :ref:`ConsoleCommandRegister<ConsoleCommandRegister>`, :ref:`ConsoleCommandID<ConsoleCommandID>`, :ref:`ConsoleParseCmdLine<ConsoleParseCmdLine>`, :ref:`ConsoleCmdLineParam<ConsoleCmdLineParam>`, :ref:`ConsoleCmdLineParamType<ConsoleCmdLineParamType>`

