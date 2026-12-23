.. _ConsolePause:

============
ConsolePause
============

Pauses the console, with a message to the user.

::

   ConsolePause PROTO dwConMsgType:DWORD


**Parameters**

* ``dwConMsgType`` - a constant value to determine the pause message to display, can be one of the following:



**Returns**

None.



**Notes**

If ``dwConMsgType`` is not one of the constants above, it can be an address of a null terminated string to use instead.



**Examples**

::


   .code
   
   Invoke ConsolePause, CON_PAUSE_ANY_KEY_CONTINUE




**See Also**

:ref:`ConsoleSendEnterKey<ConsoleSendEnterKey>`

