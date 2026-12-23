.. _ConsoleClearScreen:

==================
ConsoleClearScreen
==================

Clear the screen of the console.

::

   ConsoleClearScreen PROTO 


**Parameters**

None.


**Returns**

TRUE if successful, or FALSE otherwise.



**Examples**

::


   .data
   szConsoleMsg db "Welcome to the console.",0
   szCRLF DB 13,10,0

   .code

   Invoke ConsoleClearScreen
   Invoke ConsoleText, Addr szConsoleMsg
   Invoke ConsoleText, Addr szCRLF




**See Also**

:ref:`ConsoleCls<ConsoleCls>`

