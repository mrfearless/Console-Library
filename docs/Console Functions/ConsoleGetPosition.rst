.. _ConsoleGetPosition:

==================
ConsoleGetPosition
==================

Gets the current console position.

::

   ConsoleGetPosition PROTO lpdwXpos:DWORD, lpdwYpos:DWORD


**Parameters**

* ``lpdwXpos`` - pointer to a dword to store the x co-ordinate.

* ``lpdwYpos`` - pointer to a dword to store the y co-ordinate.



**Returns**

eax contains row and column combined in one dword value.



**Examples**

::


   .data
   dwXPos DD 0
   dwYPos DD 0
   
   .code
   
   Invoke ConsoleGetPosition, Addr dwXPos, Addr dwYPos




**See Also**

:ref:`ConsoleSetPosition<ConsoleSetPosition>`, :ref:`ConsoleXYtoRowCol<ConsoleXYtoRowCol>`, :ref:`ConsoleRowColtoXY<ConsoleRowColtoXY>`

