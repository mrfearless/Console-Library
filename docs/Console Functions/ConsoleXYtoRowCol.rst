.. _ConsoleXYtoRowCol:

=================
ConsoleXYtoRowCol
=================

Convert x and y co-ordinates to a value containing the row and column.

::

   ConsoleXYtoRowCol PROTO dwXpos:DWORD, dwYpos:DWORD, lpdwRowCol:DWORD


**Parameters**

* ``dwXpos`` - x co-ordinate to convert.

* ``dwYpos`` - y co-ordinate to convert.

* ``lpdwRowCol`` - pointer to a dword value to store the convered value.



**Returns**

eax contains the combined row and column


**Examples**

::


   .data
   dwOriginalXPos DD 0
   dwOriginalYPos DD 0
   dwRowCol DD 0

   .code

   Invoke ConsoleGetPosition, Addr dwOriginalXPos, Addr dwOriginalYPos
   Invoke ConsoleXYtoRowCol, dwOriginalXPos, dwOriginalYPos, Addr dwRowCol




**See Also**

:ref:`ConsoleGetPosition<ConsoleGetPosition>`, :ref:`ConsoleSetPosition<ConsoleSetPosition>`, :ref:`ConsoleRowColtoXY<ConsoleRowColtoXY>`

