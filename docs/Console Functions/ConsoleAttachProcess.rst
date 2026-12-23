.. _ConsoleAttachProcess:

====================
ConsoleAttachProcess
====================

Attaches a console to a specified process.

::

   ConsoleAttachProcess PROTO dwProcessID:DWORD


**Parameters**

* ``dwProcessID`` - id of process to attach console to. 



**Returns**

TRUE if successful, or FALSE otherwise.



**Examples**

::


   .data
   szMyTitle db "Console Mode Application",0
   szConsoleMsg db "Welcome to the console.",0
   szConTitle DB MAX_PATH DUP (0)
   dwPID DD 0

   .code

   Invoke ConsoleAttachProcess, dwPID

   ; Save current console title for later and set our own 
   Invoke ConsoleGetTitle, Addr szConTitle, SIZEOF szConTitle
   Invoke ConsoleSetTitle, Addr szMyTitle

   Invoke ConsoleStdOut, Addr szConsoleMsg

   ; Do other stuff here

   ; Restore console title and free it before exiting.
   Invoke ConsoleSetTitle, Addr szConTitle
   Invoke ConsoleFree




**See Also**

:ref:`ConsoleAttach<ConsoleAttach>`, :ref:`ConsoleFree<ConsoleFree>`, :ref:`ConsoleStarted<ConsoleStarted>`

