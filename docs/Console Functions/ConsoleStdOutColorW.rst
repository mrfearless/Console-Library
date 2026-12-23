.. _ConsoleStdOutColorW:

===================
ConsoleStdOutColorW
===================

Output colored text to the console (UNICODE).

::

   ConsoleStdOutColorW PROTO lpszConWideText:DWORD, Color:DWORD


**Parameters**

* ``lpszConWideText`` - pointer to a string to output to the console.

* ``Color`` - constant defining which colors to use for foreground or background



**Returns**

No of bytes output to console, which is the length of the lpszConWideText string.



**Notes**

Color constants can be a combination of the following:

- ``FOREGROUND_BLUE``
- ``FOREGROUND_GREEN``
- ``FOREGROUND_RED``
- ``FOREGROUND_INTENSITY``
- ``FOREGROUND_WHITE``
- ``FOREGROUND_YELLOW``
- ``FOREGROUND_CYAN``
- ``FOREGROUND_MAGENTA``
- ``FOREGROUND_BLACK``
- ``BACKGROUND_BLUE``
- ``BACKGROUND_GREEN``
- ``BACKGROUND_RED``
- ``BACKGROUND_INTENSITY``
- ``BACKGROUND_WHITE``
- ``BACKGROUND_YELLOW``
- ``BACKGROUND_CYAN``
- ``BACKGROUND_MAGENTA``
- ``BACKGROUND_BLACK``
- ``FOREGROUND_INTENSE_RED``
- ``FOREGROUND_INTENSE_GREEN``
- ``FOREGROUND_INTENSE_BLUE``
- ``FOREGROUND_INTENSE_WHITE``
- ``FOREGROUND_INTENSE_YELLOW``
- ``FOREGROUND_INTENSE_CYAN``
- ``FOREGROUND_INTENSE_MAGENTA``
- ``BACKGROUND_INTENSE_RED``
- ``BACKGROUND_INTENSE_GREEN``
- ``BACKGROUND_INTENSE_BLUE``
- ``BACKGROUND_INTENSE_WHITE``
- ``BACKGROUND_INTENSE_YELLOW``
- ``BACKGROUND_INTENSE_CYAN``
- ``BACKGROUND_INTENSE_MAGENTA``


**Examples**

::


   .data
   szConsoleMsg db "W",0,"e",0,"l",0,"c",0,"o",0,"m",0,"e",0," ",0,"t",0,"o",0," ",0,"t",0,"h",0,"e",0," ",0,"c",0,"o",0,"n",0,"s",0,"o",0,"l",0,"e",0,".",0
   szCRLF DB 13,0,10,0,0,0

   .code

   Invoke ConsoleStdOutColorW, Addr szConsoleMsg, FOREGROUND_INTENSITY
   Invoke ConsoleStdOutW, Addr szCRLF




**See Also**

:ref:`ConsoleStdOutW<ConsoleStdOutW>`, :ref:`ConsoleTextW<ConsoleTextW>`, :ref:`ConsoleTextColorW<ConsoleTextColorW>`, :ref:`ConsoleStdInW<ConsoleStdInW>`

