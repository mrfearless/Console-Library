.. _ConsoleCursorVisible:

====================
ConsoleCursorVisible
====================

Determines if the blinking cursor is visible on the command line.

::

   ConsoleCursorVisible PROTO 


**Parameters**

None.


**Returns**

TRUE if the cursor is visible, or FALSE otherwise.



**Examples**

::


   .data
   bCursorVisible DD FALSE
   
   .code
   
   Invoke ConsoleCursorVisible
   mov bCursorVisible, eax

   .IF bCursorVisible == TRUE
      Invoke ConsoleCursorHide
      mov bCursorVisible, FALSE
   .ELSE
      Invoke ConsoleCursorShow
      mov bCursorVisible, TRUE
   .ENDIF




**See Also**

:ref:`ConsoleCursorShow<ConsoleCursorShow>`, :ref:`ConsoleCursorHide<ConsoleCursorHide>`

