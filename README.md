# autohotkey-configs

AutoHotkey v2 configuration for Left Alt navigation on Windows, designed for a compact Onikuma gaming keyboard where several navigation/editing keys are missing or awkward.

## Files

- `Navigation.ahk` — active script. Copy/sync to `C:\Users\abdullyahuza\Desktop\Navigation.ahk`.
- `Navigation-README.md` — Windows Desktop copy of the setup notes.
- `AHK_NAVIGATION_SETUP.md` — full documentation: key map, modifier behavior, troubleshooting, change history.
- `backups/Navigation-backup-before-extra-keys.ahk` — previous script version before extra keys were added.

## Quick start

```powershell
& "C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe" "C:\Users\abdullyahuza\Desktop\Navigation.ahk"
```

AutoHotkey v2.0.34 or newer is required. To start automatically at login, place a shortcut to the script in:

```text
C:\Users\abdullyahuza\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup
```

## Key map

Hold **Left Alt**:

| Key | Action |
|---|---|
| `i` / `k` / `j` / `l` | Up / Down / Left / Right |
| `u` / `o` | Page Up / Page Down |
| `,` / `.` | Home / End |
| `x` | Delete |
| `b` | Backspace |
| `t` | Tab |
| `e` | Esc |
| `r` | Enter |
| `p` | PrintScreen |
| `[` / `]` / `\` | Volume Down / Up / Mute |

Shift and Ctrl are preserved, so `Left Alt + Shift + k` selects downward and `Left Alt + Ctrl + l` jumps to the edge of data in Excel/WPS/LibreOffice.

See `AHK_NAVIGATION_SETUP.md` for full details.
