.. _ConsoleTextW:

============
ConsoleTextW
============

Alias for ConsoleStdOutW (UNICODE).

::

   ConsoleTextW PROTO lpszConWideText:DWORD


**Parameters**

* ``lpszConWideText`` - pointer to a unicode string to output to the console.



**Returns**

No of bytes output to console, which is the length of the lpszConWideText string.



**Notes**

Output carriage return and line feed to move the console position to the next line, otherwise console output is appended on the current line.  


**Examples**

::


   .data
   szConsoleMsg db "W",0,"e",0,"l",0,"c",0,"o",0,"m",0,"e",0," ",0,"t",0,"o",0," ",0,"t",0,"h",0,"e",0," ",0,"c",0,"o",0,"n",0,"s",0,"o",0,"l",0,"e",0,".",0
   szCRLF DB 13,0,10,0,0,0

   .code

   Invoke ConsoleTextW, Addr szConsoleMsg
   Invoke ConsoleTextW, Addr szCRLF




**See Also**

:ref:`ConsoleStdOutW<ConsoleStdOutW>`, :ref:`ConsoleStdOutColorW<ConsoleStdOutColorW>`, :ref:`ConsoleTextColorW<ConsoleTextColorW>`, :ref:`ConsoleStdInW<ConsoleStdInW>`

