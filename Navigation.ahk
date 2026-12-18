#Requires AutoHotkey v2.0

; Left Alt acts as the navigation modifier.
; The * prefix lets these work even if modifiers such as Shift/Ctrl are held.
; Shift/Ctrl are added back explicitly so selection shortcuts work in Excel/WPS/LO.

Nav(key) {
    mods := ""
    if GetKeyState("Shift", "P")
        mods .= "+"
    if GetKeyState("Ctrl", "P")
        mods .= "^"
    Send mods "{" key "}"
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

; Keys often missing or awkward on compact/gaming keyboards
*<!x::Nav("Delete")
*<!b::Nav("Backspace")
*<!t::Nav("Tab")
*<!e::Nav("Esc")
*<!r::Nav("Enter")
*<!p::Send "{PrintScreen}"

; Media keys (useful if the keyboard has no dedicated media controls)
*<![::Send "{Volume_Down}"
*<!]::Send "{Volume_Up}"
*<!\::Send "{Volume_Mute}"
