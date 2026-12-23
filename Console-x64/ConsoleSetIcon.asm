.686
.MMX
.XMM
.x64

option casemap : none
option win64 : 11
option frame : auto
option stackbase : rsp

_WIN64 EQU 1
WINVER equ 0501h

include windows.inc

includelib kernel32.lib
includelib user32.lib

include Console.inc


.CODE

ALIGN 8
;------------------------------------------------------------------------------
; ConsoleSetIcon
; 
; Sets the icon for the console window.
; 
; Parameters:
; 
; * IcoResID - icon resource id to set the console window to.
; 
; Returns:
; 
; None.
;
; Examples:
;
;   .const
;   ICO_CONSOLE EQU 101 ; Resource ID of Console Icon
;
;   .code
;   
;   Invoke ConsoleSetIcon, ICO_CONSOLE
;  
;------------------------------------------------------------------------------
ConsoleSetIcon PROC FRAME IcoResID:QWORD
    LOCAL hMod:QWORD
    LOCAL hConIcon:QWORD
    LOCAL hConWnd:QWORD
    
    .IF IcoResID == 0
        ret
    .ENDIF
    
    Invoke GetModuleHandle, 0
    mov hMod, rax
    Invoke LoadImage, hMod, IcoResID, IMAGE_ICON, 16, 16, LR_DEFAULTCOLOR or LR_SHARED
    mov hConIcon, rax

    ; https://community.intel.com/t/setconsoleicon-problems-in-windows-10/79530/4
    Invoke GetConsoleWindow
    mov hConWnd, rax
    Invoke SendMessage, hConWnd, WM_SETICON, ICON_SMALL, hConIcon
    Invoke SendMessage, hConWnd, WM_SETICON, ICON_BIG, hConIcon
    
    xor rax, rax
    ret
ConsoleSetIcon endp


END
