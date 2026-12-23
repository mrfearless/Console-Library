.. _ConsoleCls:

==========
ConsoleCls
==========

Clear the screen of the console.

::

   ConsoleCls PROTO 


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

   Invoke ConsoleCls
   Invoke ConsoleStdOut, Addr szConsoleMsg
   Invoke ConsoleStdOut, Addr szCRLF




**See Also**

:ref:`ConsoleClearScreen<ConsoleClearScreen>`

