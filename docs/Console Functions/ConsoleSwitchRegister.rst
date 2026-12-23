.. _ConsoleSwitchRegister:

=====================
ConsoleSwitchRegister
=====================

Register a switch for use with cmdline. / or - or --

::

   ConsoleSwitchRegister PROTO lpszSwitch:DWORD, dwSwitchID:DWORD


**Parameters**

* ``lpszSwitch`` - pointer to string containing switch to register.

* ``dwSwitchID`` - a constant value used to represent the switch later on.



**Returns**

TRUE if successful, or FALSE otherwise.



**Examples**

::


   .const
   SWITCH_HELP                     EQU 0 ; /? -? --? help switch

   .data
   SwitchHelp                      DB '/?',0

   .code

   Invoke ConsoleSwitchRegister, Addr SwitchHelp, SWITCH_HELP




**See Also**

:ref:`ConsoleSwitchID<ConsoleSwitchID>`, :ref:`ConsoleCommandRegister<ConsoleCommandRegister>`, :ref:`ConsoleCommandID<ConsoleCommandID>`, :ref:`ConsoleParseCmdLine<ConsoleParseCmdLine>`, :ref:`ConsoleCmdLineParam<ConsoleCmdLineParam>`, :ref:`ConsoleCmdLineParamType<ConsoleCmdLineParamType>`

