.. _ConsoleCmdLineParamType:

=======================
ConsoleCmdLineParamType
=======================

Analyse the paramter and return a constant that reflects what it likely is.

::

   ConsoleCmdLineParamType PROTO dwParametersArray:DWORD, dwParameterToFetch:DWORD, dwTotalParameters:DWORD


**Parameters**

* ``dwParametersArray`` - pointer to the array of parameters from the command line, parsed by the ConsoleParseCmdLine function.

* ``dwParameterToFetch`` - the index of the parameter to fetch the type for.

* ``dwTotalParameters`` - total parameters in the array.



**Returns**

in eax a constant value representing the parameter type:

- ``CMDLINE_PARAM_TYPE_ERROR``
- ``CMDLINE_PARAM_TYPE_UNKNOWN``
- ``CMDLINE_PARAM_TYPE_SWITCH``
- ``CMDLINE_PARAM_TYPE_COMMAND``
- ``CMDLINE_PARAM_TYPE_FILESPEC``
- ``CMDLINE_PARAM_TYPE_FILENAME``
- ``CMDLINE_PARAM_TYPE_FOLDER``


**Examples**

::


   .data
   CmdLineParameters               DB 1024 DUP (0)
   TotalCmdLineParameters          DD 0
   CmdLineParam                    DB 256 DUP (0)

   .code

   Invoke GetCommandLine
   Invoke ConsoleParseCmdLine, Addr CmdLineParameters
   mov TotalCmdLineParameters, eax ; will be at least 1 as param 0 is name of exe

   ; Get The 1st Parameter From All The Parameters
   Invoke ConsoleCmdLineParam, Addr CmdLineParameters, 1, TotalCmdLineParameters, Addr CmdLineParam
   
   ; Get 1st Parameter Type
   Invoke ConsoleCmdLineParamType, Addr CmdLineParameters, 1, TotalCmdLineParameters
   .IF eax == CMDLINE_PARAM_TYPE_ERROR
       ; Additional processing here.
   
   .ELSEIF eax == CMDLINE_PARAM_TYPE_UNKNOWN
       ; Additional processing here.
   
   .ELSEIF eax == CMDLINE_PARAM_TYPE_SWITCH
       ; Additional processing here.
   
   .ELSEIF eax == CMDLINE_PARAM_TYPE_COMMAND
       ; Additional processing here.
   
   .ELSEIF eax == CMDLINE_PARAM_TYPE_FILESPEC
       ; Additional processing here.
       
   .ELSEIF eax == CMDLINE_PARAM_TYPE_FILENAME
       ; Additional processing here.
   
   .ELSEIF eax == CMDLINE_PARAM_TYPE_FOLDER
       ; Additional processing here.
       
   .ENDIF
   



**See Also**

:ref:`ConsoleParseCmdLine<ConsoleParseCmdLine>`, :ref:`ConsoleCmdLineParam<ConsoleCmdLineParam>`, :ref:`ConsoleSwitchID<ConsoleSwitchID>`, :ref:`ConsoleSwitchRegister<ConsoleSwitchRegister>`, :ref:`ConsoleCommandRegister<ConsoleCommandRegister>`, :ref:`ConsoleCommandID<ConsoleCommandID>`, 

