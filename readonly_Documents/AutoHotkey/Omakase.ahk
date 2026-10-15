#Requires AutoHotkey v2.0
#SingleInstance force
ListLines 0
SendMode "Input"
SetWorkingDir A_ScriptDir
KeyHistory 0
#WinActivateForce

ProcessSetPriority "H"

SetWinDelay -1
SetControlDelay -1

#Include VD.ah2

; Alt+<n>        -> go to workspace <n>
; Alt+Shift+<n>  -> move the active window to workspace <n> and follow it

; Win+W   -> Alt+F4 (close active window)
#w::Send "!{F4}"

; CapsLock                     -> Esc when tapped
; CapsLock+mods+h/j/k/l        -> arrow keys while held (any modifiers)
; CapsLock+Tab                 -> toggle the real CapsLock
SetCapsLockState "AlwaysOff"
CapsLock::Send "{Esc}"
CapsLock & Tab::SetCapsLockState !GetKeyState("CapsLock", "T")
#HotIf GetKeyState("CapsLock", "P")
*h::Send "{Blind}{Left}"
*j::Send "{Blind}{Down}"
*k::Send "{Blind}{Up}"
*l::Send "{Blind}{Right}"
#HotIf

Loop 9 {
    n := A_Index
    Hotkey "!" n, switchWorkspace.Bind(n)
    Hotkey "!+" n, moveWindowToWorkspace.Bind(n)
}

switchWorkspace(n, *) {
    if (n > VD.getCount())
        return
    if (VD.getCurrentDesktopNum() != n) {
        WinActivate "ahk_class Shell_TrayWnd"
        VD.goToDesktopNum(n)
        WinMinimize "ahk_class Shell_TrayWnd"
    }
}

moveWindowToWorkspace(n, *) {
    if (n > VD.getCount())
        return
    hwnd := WinExist("A")
    if (!hwnd)
        return
    VD.MoveWindowToDesktopNum("ahk_id " hwnd, n).follow()
}