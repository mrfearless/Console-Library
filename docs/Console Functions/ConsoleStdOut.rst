.. _ConsoleStdOut:

=============
ConsoleStdOut
=============

Output text to the console.

::

   ConsoleStdOut PROTO lpszConText:DWORD


**Parameters**

* ``lpszConText`` - pointer to a string to output to the console.



**Returns**

No of bytes output to console, which is the length of the lpszConText string.



**Notes**

Output carriage return and line feed to move the console position to the next line, otherwise console output is appended on the current line. 


**Examples**

::


   .data
   szConsoleMsg db "Welcome to the console.",0
   szCRLF DB 13,10,0

   .code

   Invoke ConsoleStdOut, Addr szConsoleMsg
   Invoke ConsoleStdOut, Addr szCRLF




**See Also**

:ref:`ConsoleStdErr<ConsoleStdErr>`, :ref:`ConsoleError<ConsoleError>`, :ref:`ConsoleText<ConsoleText>`, :ref:`ConsoleStdOutColor<ConsoleStdOutColor>`, :ref:`ConsoleTextColor<ConsoleTextColor>`, :ref:`ConsoleStdIn<ConsoleStdIn>`

