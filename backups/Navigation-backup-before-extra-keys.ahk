#Requires AutoHotkey v2.0

; Left Alt acts as the navigation modifier.
; The * prefix lets these work even if other modifiers are held.
; Shift/Ctrl are added back explicitly so selection shortcuts work in Excel/WPS/LO.

Nav(key) {
    mods := ""
    if GetKeyState("Shift", "P")
        mods .= "+"
    if GetKeyState("Ctrl", "P")
        mods .= "^"
    Send mods "{" key "}"
}

*<!i::Nav("Up")
*<!k::Nav("Down")
*<!j::Nav("Left")
*<!l::Nav("Right")
*<!u::Nav("PgUp")
*<!o::Nav("PgDn")
*<!,::Nav("Home")
*<!.::Nav("End")
