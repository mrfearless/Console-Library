.. _ConsoleSetTitle:

===============
ConsoleSetTitle
===============

Sets the title bar for the current console window.

::

   ConsoleSetTitle PROTO lpszConTitle:DWORD


**Parameters**

* ``lpszConTitle`` - pointer to a string containing the title text to set



**Returns**

TRUE if successful, or FALSE otherwise.



**Examples**

::


   .data
   szMyTitle db "Console Mode Application",13,10,0
   szConTitle DB MAX_PATH DUP (0)
   
   .code
   
   Invoke ConsoleGetTitle, Addr szConTitle, SIZEOF szConTitle
   Invoke ConsoleSetTitle, Addr szMyTitle
   Invoke ConsolePause, CON_PAUSE_ANY_KEY_CONTINUE
   Invoke ConsoleSetTitle, Addr szConTitle




**See Also**

:ref:`ConsoleGetTitle<ConsoleGetTitle>`

