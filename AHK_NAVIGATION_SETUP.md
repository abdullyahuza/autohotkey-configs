# AutoHotkey Navigation Setup

Last updated: 2026-12-18

## Purpose

Use **Left Alt** as a navigation modifier, mainly because the Onikuma gaming keyboard is awkward for navigation/editing keys (Home, End, Page Up/Down, Delete, etc.). Normal typing is unaffected: the keys below only act when **Left Alt is held**.

## Files

| Item | Path |
|---|---|
| Active script | `C:\Users\abdullyahuza\Desktop\Navigation.ahk` |
| Backup before extra keys | `C:\Users\abdullyahuza\Desktop\Navigation-backup-before-extra-keys.ahk` |
| AutoHotkey executable | `C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe` |
| AutoHotkey version | v2.0.34 |
| Startup shortcut | `C:\Users\abdullyahuza\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\Navigation.ahk.lnk` |
| This document (WSL) | `/home/ayahuza/settings/AHK_NAVIGATION_SETUP.md` |
| This document (Windows) | `C:\Users\abdullyahuza\Desktop\Navigation-README.md` |

## Key map — hold Left Alt

| Left Alt + | Sends | Purpose |
|---|---|---|
| `i` | Up | Move up |
| `k` | Down | Move down |
| `j` | Left | Move left |
| `l` | Right | Move right |
| `u` | PgUp | Page up |
| `o` | PgDn | Page down |
| `,` (or `h`) | Home | Start of line/row |
| `.` (or `n`) | End | End of line/row |
| `x` | Delete | Delete forward |
| `b` | Backspace | Delete backward |
| `t` | Tab | Tab / move to next field |
| `e` | Esc | Cancel / close dialog |
| `r` | Enter | Confirm / new line |
| `p` | PrintScreen | Screenshot (if no PrtSc key) |
| `[` | Volume Down | Lower volume |
| `]` | Volume Up | Raise volume |
| `\` | Volume Mute | Mute/unmute |

## Important modifier combinations

The script checks physical Shift/Ctrl and adds them back to the sent key. So these work in Excel, WPS Office, and LibreOffice:

| You press | Sent to app | Use |
|---|---|---|
| Left Alt + `i/j/k/l` | Arrow key | Move cursor/cell |
| Left Alt + Shift + `i/j/k/l` | Shift + Arrow | Extend selection by one row/column |
| Left Alt + Ctrl + `i/j/k/l` | Ctrl + Arrow | Jump to edge of data block |
| Left Alt + Ctrl + Shift + `i/j/k/l` | Ctrl + Shift + Arrow | Select to edge of data block |
| Left Alt + `u/o` | PgUp/PgDn | Page navigation; add Shift to select a page |
| Left Alt + `,/.` | Home/End | Line/row start/end; add Shift to select |

Example: in Excel, hold **Left Alt + Shift** and tap `k` to extend the selection downward.

## How it works

- `<!` means **Left Alt specifically** (right Alt is not the trigger).
- `*` means the hotkey still fires if other modifiers such as Shift/Ctrl are held.
- The `Nav()` function builds the key with optional `+` (Shift) and `^` (Ctrl), then sends a clean key without Alt.
- This avoids the earlier problem where `{Blind}` kept Alt active and apps received Alt+Arrow shortcuts instead of plain arrows.
- `SetCapsLockState` is no longer used; CapsLock is untouched.

## Start / stop / reload

The script should start automatically at Windows login via the Startup shortcut.

Manual launch:

```powershell
& "C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe" "C:\Users\abdullyahuza\Desktop\Navigation.ahk"
```

Reload: right-click the AutoHotkey tray icon → **Reload**.

Stop all AutoHotkey v2 instances:

```powershell
Get-Process -Name AutoHotkey64 -ErrorAction SilentlyContinue | Stop-Process -Force
```

Check what is running:

```powershell
Get-CimInstance Win32_Process |
  Where-Object {$_.Name -eq "AutoHotkey64.exe"} |
  Select-Object ProcessId,CommandLine | Format-List
```

Validate script syntax before running:

```powershell
& "C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe" /validate "C:\Users\abdullyahuza\Desktop\Navigation.ahk"
```

Exit code `0` means syntax is OK.

## Troubleshooting

1. **Nothing happens** — check that `AutoHotkey64.exe` is running with `Navigation.ahk` in its command line. If not, launch it manually.
2. **Shift selection doesn't work** — confirm you are holding **Left Alt + Shift** together before tapping `i/j/k/l`. The script preserves Shift.
3. **App steals the combo** — some full-screen games or elevated apps may intercept hotkeys before AutoHotkey. Run the app windowed or run AutoHotkey as administrator if needed.
4. **Keyboard changed** — the hotkeys use virtual key names, so they are not tied to a specific keyboard layout. If the Onikuma software remaps keys, disable its profiling for `i/j/k/l/u/o/x/b/t/e/r/p/[`/`]`.
5. **Don't lose changes** — keep a copy before editing; a backup exists at `Navigation-backup-before-extra-keys.ahk`.

## Change history

- Started with CapsLock held as modifier (`GetKeyState("CapsLock","P")`, `SetCapsLockState "AlwaysOff"`).
- Switched to Left Alt held (`GetKeyState("LAlt","P")`); found that `{Blind}` sent Alt+Arrow shortcuts, not plain arrows.
- Replaced `#HotIf` with direct left-Alt hotkeys (`*<!...`) and plain `Send`.
- Added Shift/Ctrl preservation via `Nav()` for Excel/WPS/LibreOffice selection.
- Added Delete/Backspace/Tab/Esc/Enter/PrintScreen/volume combos for keys missing or awkward on the Onikuma keyboard.
