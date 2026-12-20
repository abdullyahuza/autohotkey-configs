#Requires AutoHotkey v2.0
#UseHook
A_MenuMaskKey := "vkE8"  ; prevents Alt-up from activating the window menu

; Left Alt acts as the navigation modifier.
; The * prefix lets these work even if modifiers such as Shift/Ctrl are held.
; Shift/Ctrl are added back explicitly so selection shortcuts work in Excel/WPS/LO.

Nav(key) {
    mods := ""
    if GetKeyState("Shift", "P")
        mods .= "+"
    if GetKeyState("Ctrl", "P")
        mods .= "^"
    ; Mask Alt release so the menu bar doesn't activate, then release Alt so the
    ; target app receives a plain nav key (not Alt+key). Restore Alt if still held.
    SendEvent "{Blind}{vkE8 down}{LAlt up}{vkE8 up}"
    SendEvent "{Blind}" mods "{" key "}"
    if GetKeyState("LAlt", "P")
        SendEvent "{Blind}{LAlt down}"
}

; Core navigation
*<!i::Nav("Up")
*<!k::Nav("Down")
*<!j::Nav("Left")
*<!l::Nav("Right")
*<!u::Nav("PgUp")
*<!o::Nav("PgDn")
*<!vkBC::Nav("Home")  ; comma (,) — vkBC is layout-safe
*<!vkBE::Nav("End")   ; period (.) — vkBE is layout-safe
*<!h::Nav("Home")     ; alternative
*<!n::Nav("End")      ; alternative

; Keys often missing or awkward on compact/gaming keyboards
*<!x::Nav("Delete")
*<!d::Nav("Delete")   ; alternative
*<!b::Nav("Backspace")
*<!t::Nav("Tab")
*<!e::Nav("Esc")
*<!r::Nav("Enter")
*<!p::SendEvent "{PrintScreen}"

; Media keys (useful if the keyboard has no dedicated media controls)
*<![::SendEvent "{Volume_Down}"
*<!]::SendEvent "{Volume_Up}"
*<!\::SendEvent "{Volume_Mute}"
