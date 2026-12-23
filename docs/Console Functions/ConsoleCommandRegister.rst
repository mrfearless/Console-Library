.. _ConsoleCommandRegister:

======================
ConsoleCommandRegister
======================

Register a command for use with cmdline. (no / or - or --)

::

   ConsoleCommandRegister PROTO lpszCommand:DWORD, dwCommandID:DWORD


**Parameters**

* ``lpszCommand`` - pointer to string containing command to register.

* ``dwCommandID`` - a constant value used to represent the command later on.



**Returns**

TRUE if successful, or FALSE otherwise.



**Examples**

::


   .const
   COMMAND_COMPRESS                EQU 0

   .data
   szCompress                      DB 'c',0

   .code

   Invoke ConsoleCommandRegister, Addr szCompress, COMMAND_COMPRESS




**See Also**

:ref:`ConsoleCommandID<ConsoleCommandID>`, :ref:`ConsoleSwitchRegister<ConsoleSwitchRegister>`, :ref:`ConsoleSwitchID<ConsoleSwitchID>`, :ref:`ConsoleParseCmdLine<ConsoleParseCmdLine>`, :ref:`ConsoleCmdLineParam<ConsoleCmdLineParam>`, :ref:`ConsoleCmdLineParamType<ConsoleCmdLineParamType>`

