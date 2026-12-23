.. _ConsoleGetTitle:

===============
ConsoleGetTitle
===============

Retrieves the title bar string for the current console window.

::

   ConsoleGetTitle PROTO lpszConTitle:DWORD, dwSizeConTitle:DWORD


**Parameters**

* ``lpszConTitle`` - pointer to a buffer to contain the title text of the console

* ``dwSizeConTitle`` - size of the buffer pointed to by the lpszConTitle param.



**Returns**

Length, in characters, of the console title, or 0 otherwise.



**Examples**

::


   .data
   szConTitle DB MAX_PATH DUP (0)
   
   .code
   
   Invoke ConsoleGetTitle, Addr szConTitle, SIZEOF szConTitle




**See Also**

:ref:`ConsoleSetTitle<ConsoleSetTitle>`

