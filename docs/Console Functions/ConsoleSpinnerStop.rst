.. _ConsoleSpinnerStop:

==================
ConsoleSpinnerStop
==================

Stops the console spinner.

::

   ConsoleSpinnerStop PROTO 


**Parameters**

None.


**Returns**

TRUE if successful, or FALSE otherwise.



**Notes**

Restores the console cursor if it was shown before spinner was started.
Restores the original character overwritten by the spinner when stopped.
Restores the original console position when spinner is stopped.



**Examples**

::


   .data
   szOutFile DB "[>] ",0
   szFilename DB "Somefile.txt",0
   szDone DB "Finished processing file.",0
   szCRLF DB 13,10,0

   .code

   Invoke ConsoleStdOut, Addr szOutFile
   Invoke ConsoleStdOut, Addr szFilename
   Invoke ConsoleStdOut, Addr szCRLF

   Invoke ConsoleSpinnerStart, SPINNER_WATERDRIP, 75, 1, -1
   
   ; Some processing of file occurs, whilst spinner is spinning.
   
   Invoke ConsoleSpinnerStop

   Invoke ConsoleStdOut, Addr szDone
   Invoke ConsoleStdOut, Addr szCRLF




**See Also**

:ref:`ConsoleSpinnerStart<ConsoleSpinnerStart>`

