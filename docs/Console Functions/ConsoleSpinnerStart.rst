.. _ConsoleSpinnerStart:

===================
ConsoleSpinnerStart
===================

Creates and starts animating a command line spinner.

::

   ConsoleSpinnerStart PROTO dwSpinStyle:DWORD, dwSpinSpeed:DWORD, dwXoffset:DWORD, dwYoffset:DWORD


**Parameters**

* ``dwSpinStyle`` - constant indicating the style of spinner to use.

* ``dwSpinSpeed`` - milliseconds interval for animating next character in spinner.

* ``dwXoffset`` - x offset from current console position to position spinner at.

* ``dwYoffset`` - y offset from current console position to position spinner at.



**Returns**

TRUE if successful, or FALSE otherwise.



**Notes**

``dwSpinStyle`` can be one of the following:

+----------------------+----------------------+---------------------+
| **Style**            | **Spinner**          | **Notes**           |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE1``    | \|/-\\               | Classic Spinner     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE2``    | ^>v<                 | Spinning Arrows     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE3``    | +x                   | Basic Spinner       |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE4``    | .oOo                 | Balloon 1           |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE5``    | ..ooOOoo             | Balloon 2           |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE6``    | _-^-                 |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE7``    | .-^-0                |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE8``    | _-^-v                |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE9``    | .-^-v                |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE10``   | -^-v                 | Spinning V          |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE11``   | _.oOo.               | Bouncing Ball       |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE12``   | ({|})                | Wiggly Line         |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE13``   | \|.!'!               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE14``   | .!'!                 |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE15``   | .:':                 |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE16``   | .'                   |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE17``   | .-'-                 |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE18``   | _.-'-.               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE19``   | <|>                  |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE20``   | .-\\|/-              | Wiper 1             |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE21``   | .-\\|/-.-/\|\\-      | Wiper 2             |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE22``   | .-+T+-               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE23``   | .-+^+-               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE24``   | .-+*+-               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE25``   | .-+*^*+-             |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE26``   |   \'\'\'\*\*._       | Water Drip          |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE27``   | \`'~-.               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE28``   | \`'~-.-~'            |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE29``   | '~-.-~               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE30``   | '~-_-~               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE31``   | '~-._.-~             |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE32``   | :.:.                 |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE33``   | :.:..:.:.            |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE34``   | . .                  |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE35``   | \* \*                |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE36``   | o o                  |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE37``   | o . o . O . O .      |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE38``   | O ~ O ~              |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE39``   | #=                   |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE40``   | # =                  |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE41``   | \*o                  |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE42``   | \* o                 |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE43``   | \* o .               |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE44``   | d|b                  |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE45``   | -+=#                 |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE46``   | -~=#>                |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE47``   |  .:-=+*#%@           |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_STYLE48``   |  .:-=+*#%@@%#*+=-:.  |                     |
+----------------------+----------------------+---------------------+
|``SPINNER_CLASSIC``   | \|/-\\               | Classic Spinner     |
+----------------------+----------------------+---------------------+
|``SPINNER_ARROWS``    | ^>v<                 | Spinning Arrows     |
+----------------------+----------------------+---------------------+
|``SPINNER_BASIC``     | +x                   | Basic Spinner       |
+----------------------+----------------------+---------------------+
|``SPINNER_BALLOON1``  | .oOo                 | Balloon 1           |
+----------------------+----------------------+---------------------+
|``SPINNER_BALLOON2``  | ..ooOOoo             | Balloon 2           |
+----------------------+----------------------+---------------------+
|``SPINNER_SPINNINGV`` | -^-v                 | Spinning V          |
+----------------------+----------------------+---------------------+
|``SPINNER_BOUNCEBALL``| _.oOo.               | Bouncing Ball       |
+----------------------+----------------------+---------------------+
|``SPINNER_WIGGLYLINE``| ({|})                | Wiggly Line         |
+----------------------+----------------------+---------------------+
|``SPINNER_WIPER1``    | .-\\|/-              | Wiper 1             |
+----------------------+----------------------+---------------------+
|``SPINNER_WIPER2``    | .-\\|/-.-/\|\\-      | Wiper 2             |
+----------------------+----------------------+---------------------+
|``SPINNER_WATERDRIP`` |   \'\'\'\*\*._       | Water Drip          |
+----------------------+----------------------+---------------------+

Calls ConsoleSpinnerProc every x milliseconds to advance the spinner char.

Call ConsoleSpinnerStop to finish.

Auto hides the console cursor whilst spinner is active.

If a CR/LF pair is included in console output before calling ConsoleSpinnerStart then you may have to adjust the Y offset by a negative value to set the spinner y position back up. A CR/LF pair will set the x position to 0.  
Setting a spinner at the end of a line works if there is no CR/LF pair in the last console output. You may need to remember to include a CR/LF pair after the spinner stops to allow new console output to continue on a new line.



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

:ref:`ConsoleSpinnerStop<ConsoleSpinnerStop>`

