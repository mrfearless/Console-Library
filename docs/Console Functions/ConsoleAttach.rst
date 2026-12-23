.. _ConsoleAttach:

=============
ConsoleAttach
=============

Attaches a console to the current process.

::

   ConsoleAttach PROTO 


**Parameters**

None.


**Returns**

TRUE if successful, or FALSE otherwise.



**Examples**

::


   .data
   szMyTitle db "Console Mode Application",13,10,0
   szConsoleMsg db "Welcome to the console.",13,10,0
   szConTitle DB MAX_PATH DUP (0)

   .code

   Invoke ConsoleAttach

   ; Save current console title for later and set our own 
   Invoke ConsoleGetTitle, Addr szConTitle, SIZEOF szConTitle
   Invoke ConsoleSetTitle, Addr szMyTitle

   Invoke ConsoleStdOut, Addr szConsoleMsg

   ; Do other stuff here

   ; Restore console title and free it before exiting.
   Invoke ConsoleSetTitle, Addr szConTitle
   Invoke ConsoleFree




**See Also**

:ref:`ConsoleAttachProcess<ConsoleAttachProcess>`, :ref:`ConsoleFree<ConsoleFree>`, :ref:`ConsoleStarted<ConsoleStarted>`

