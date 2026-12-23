.. _ConsoleCursorShow:

=================
ConsoleCursorShow
=================

Shows the blinking cursor on the command line.

::

   ConsoleCursorShow PROTO 


**Parameters**

None.


**Returns**

TRUE if successful, or FALSE otherwise.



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

:ref:`ConsoleCursorHide<ConsoleCursorHide>`, :ref:`ConsoleCursorVisible<ConsoleCursorVisible>`

