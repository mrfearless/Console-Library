.. _ConsoleStdIn:

============
ConsoleStdIn
============

Get input from the console.

::

   ConsoleStdIn PROTO lpszConInputBuffer:DWORD, dwSizeConInputBuffer:DWORD


**Parameters**

* ``lpszConInputBuffer`` - pointer to a buffer to store the console input.

* ``dwSizeConInputBuffer`` - size of the buffer pointed to by lpszConInputBuffer



**Returns**

TRUE if successful, or FALSE otherwise.



**See Also**

:ref:`ConsoleStdErr<ConsoleStdErr>`, :ref:`ConsoleError<ConsoleError>`, :ref:`ConsoleStdOut<ConsoleStdOut>`, :ref:`ConsoleText<ConsoleText>`, :ref:`ConsoleStdOutColor<ConsoleStdOutColor>`, :ref:`ConsoleTextColor<ConsoleTextColor>`

