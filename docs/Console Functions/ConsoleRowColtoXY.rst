.. _ConsoleRowColtoXY:

=================
ConsoleRowColtoXY
=================

Convert a value containing row and column to seperate x and y co-ordinates.

::

   ConsoleRowColtoXY PROTO dwRowCol:DWORD, lpdwXpos:DWORD, lpdwYpos:DWORD


**Parameters**

* ``dwRowCol`` - dword value containing the row and column to separate.

* ``lpdwXpos`` - pointer to a dword to store the x co-ordinate.

* ``lpdwYpos`` - pointer to a dword to store the y co-ordinate.



**Returns**

eax contains the combined row and column


**Examples**

::


   .data
   dwXPos DD 0
   dwYPos DD 0
   dwRowCol DD 0

   .code

   Invoke ConsoleGetPosition, Addr dwXPos, Addr dwYPos
   Invoke ConsoleXYtoRowCol, dwXPos, dwYPos, Addr dwRowCol
   Invoke ConsoleRowColtoXY, dwRowCol, Addr dwXPos, dwYPos




**See Also**

:ref:`ConsoleGetPosition<ConsoleGetPosition>`, :ref:`ConsoleSetPosition<ConsoleSetPosition>`, :ref:`ConsoleXYtoRowCol<ConsoleXYtoRowCol>`

