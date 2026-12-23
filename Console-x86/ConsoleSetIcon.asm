.686
.MMX
.XMM
.model flat, stdcall
option casemap :none

include windows.inc

include kernel32.inc
includelib kernel32.lib

include user32.inc
includelib user32.lib

include Console.inc


.CODE


ALIGN 4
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
ConsoleSetIcon PROC IcoResID:DWORD
    LOCAL hMod:DWORD
    LOCAL hConIcon:DWORD
    LOCAL hConWnd:DWORD
    
    .IF IcoResID == 0
        ret
    .ENDIF
    
    Invoke GetModuleHandle, 0
    mov hMod, eax
    Invoke LoadImage, hMod, IcoResID, IMAGE_ICON, 16, 16, LR_DEFAULTCOLOR or LR_SHARED
    mov hConIcon, eax

    ; https://community.intel.com/t/setconsoleicon-problems-in-windows-10/79530/4
    Invoke GetConsoleWindow
    mov hConWnd, eax
    Invoke SendMessage, hConWnd, WM_SETICON, ICON_SMALL, hConIcon
    Invoke SendMessage, hConWnd, WM_SETICON, ICON_BIG, hConIcon
    
    xor eax, eax
    ret
ConsoleSetIcon endp


END




