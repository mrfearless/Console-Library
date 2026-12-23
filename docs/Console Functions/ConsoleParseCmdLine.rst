.. _ConsoleParseCmdLine:

===================
ConsoleParseCmdLine
===================

Command-line parser for console applications

::

   ConsoleParseCmdLine PROTO dwParametersArray:DWORD


**Parameters**

* ``dwParametersArray`` - pointer to a large pre-allocated buffer (at least 512 bytes long), used to store an array of parameters from the command line.



**Returns**

eax contains the total number of parameters parsed and stored in the array pointed to by the ``dwParametersArray`` parameter.



**Notes**

Coded by Vortex - http://masm32.com/board/index.php?topic=2598.msg27628#msg27628


**Examples**

::


   .data
   CmdLineParameters               DB 1024 DUP (0)
   TotalCmdLineParameters          DD 0

   .code

   Invoke GetCommandLine
   Invoke ConsoleParseCmdLine, Addr CmdLineParameters
   mov TotalCmdLineParameters, eax ; will be at least 1 as param 0 is name of exe




**See Also**

:ref:`ConsoleCmdLineParam<ConsoleCmdLineParam>`, :ref:`ConsoleCmdLineParamType<ConsoleCmdLineParamType>`, :ref:`ConsoleSwitchID<ConsoleSwitchID>`, :ref:`ConsoleSwitchRegister<ConsoleSwitchRegister>`, :ref:`ConsoleCommandRegister<ConsoleCommandRegister>`, :ref:`ConsoleCommandID<ConsoleCommandID>`, 

