.. _ConsoleSetIcon:

==============
ConsoleSetIcon
==============

Sets the icon for the console window.

::

   ConsoleSetIcon PROTO IcoResID:DWORD


**Parameters**

* ``IcoResID`` - icon resource id to set the console window to.



**Returns**

None.



**Examples**

::


   .const
   ICO_CONSOLE EQU 101 ; Resource ID of Console Icon

   .code
   
   Invoke ConsoleSetIcon, ICO_CONSOLE




