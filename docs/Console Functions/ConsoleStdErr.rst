.. _ConsoleStdErr:

=============
ConsoleStdErr
=============

Output text to the error console.

::

   ConsoleStdErr PROTO lpszErrText:DWORD


**Parameters**

* ``lpszErrText`` - pointer to a string containing the error text to display



**Returns**

TRUE if successful, or FALSE otherwise.



**Examples**

::


   .data
   szConsoleErrMsg db "An error has occurred.",0
   szCRLF DB 13,10,0

   .code

   Invoke ConsoleStdErr, Addr szConsoleErrMsg
   Invoke ConsoleStdErr, Addr szCRLF




**See Also**

:ref:`ConsoleError<ConsoleError>`, :ref:`ConsoleStdOut<ConsoleStdOut>`, :ref:`ConsoleText<ConsoleText>`, :ref:`ConsoleStdOutColor<ConsoleStdOutColor>`, :ref:`ConsoleTextColor<ConsoleTextColor>`, :ref:`ConsoleStdIn<ConsoleStdIn>`

