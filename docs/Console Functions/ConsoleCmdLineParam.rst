.. _ConsoleCmdLineParam:

===================
ConsoleCmdLineParam
===================

Fetch parameter by index from command line that was parsed via the function ConsoleParseCmdLine and stored in a parameters array buffer.

::

   ConsoleCmdLineParam PROTO dwParametersArray:DWORD, dwParameterToFetch:DWORD, dwTotalParameters:DWORD, lpszReturnedParameter:DWORD


**Parameters**

* ``dwParametersArray`` - pointer to the array of parameters from the command line, parsed by the ConsoleParseCmdLine function.

* ``dwParameterToFetch`` - the index of the parameter to fetch.

* ``dwTotalParameters`` - total parameters in the array.

* ``lpszReturnedParameter`` - pointer to a buffer used to store the returned parameter. Ensure buffer is large enought to store the parameter.



**Returns**

+------------------+---------------------------------------------------------------------------------------------------------------------------------------------+
| **Return Value** | **Notes**                                                                                                                                   |
+------------------+---------------------------------------------------------------------------------------------------------------------------------------------+
| ``-1``           | if dwParametersArray is empty                                                                                                               |
+------------------+---------------------------------------------------------------------------------------------------------------------------------------------+
| ``0``            | if parameter required is invalid                                                                                                            |
+------------------+---------------------------------------------------------------------------------------------------------------------------------------------+
| ``>0``           | if parameter was fetched, on return lpszReturnedParameter will contain the string value of the parameter and eax contains the length of it. |
+------------------+---------------------------------------------------------------------------------------------------------------------------------------------+



**Notes**

1 based index for parameters in the array of parameters. 0 being the name of the exe file itself.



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




**See Also**

:ref:`ConsoleParseCmdLine<ConsoleParseCmdLine>`, :ref:`ConsoleCmdLineParamType<ConsoleCmdLineParamType>`, :ref:`ConsoleSwitchID<ConsoleSwitchID>`, :ref:`ConsoleSwitchRegister<ConsoleSwitchRegister>`, :ref:`ConsoleCommandRegister<ConsoleCommandRegister>`, :ref:`ConsoleCommandID<ConsoleCommandID>`, 

