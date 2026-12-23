.. _ConsoleStdInW:

=============
ConsoleStdInW
=============

Get input from the console (UNICODE).

::

   ConsoleStdInW PROTO lpszWideConInputBuffer:DWORD, dwSizeWideConInputBuffer:DWORD


**Parameters**

* ``lpszWideConInputBuffer`` - pointer to a buffer to store the console input.

* ``dwSizeWideConInputBuffer`` - size of the buffer pointed to by lpszWideConInputBuffer



**Returns**

TRUE if successful, or FALSE otherwise.



**See Also**

:ref:`ConsoleStdOutW<ConsoleStdOutW>`, :ref:`ConsoleStdOutColorW<ConsoleStdOutColorW>`, :ref:`ConsoleTextColorW<ConsoleTextColorW>`

