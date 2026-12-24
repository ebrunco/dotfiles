#!/usr/bin/env python3
"""Turn `hyprctl binds -j` into grouped rows for rofi."""
import html
import json
import re
import sys

# Section name -> pattern matched against the bind's description.
# The first match wins. Anything unmatched lands in "Other".
SECTIONS = [
    ("Groups", r"group"),
    ("Screenshots", r"screenshot"),
    ("Workspaces", r"workspace"),
    ("Apps", r"terminal$|browser|file manager|neovim|launcher|clipboard|calculator|emoji|music"),
    ("Windows", r"window|focus|float|fullscreen|maximize|master|split|pseudo|opacity|active process"),
    ("Sound, media, brightness", r"volume|mute|media|brightness|dictate"),
    ("Look", r"waybar|wallpaper|rofi|bar and menus"),
    ("System", r"exit|power|notification|keyboard shortcuts|accidental"),
]
ORDER = ["Apps", "Windows", "Workspaces", "Screenshots",
         "Sound, media, brightness", "Look", "System", "Groups", "Other"]

KEY_NAMES = {
    "left": "←", "right": "→", "up": "↑", "down": "↓",
    "return": "Enter", "space": "Space", "slash": "/", "comma": ",",
    "period": ".", "bracketleft": "[", "bracketright": "]", "tab": "Tab",
    "mouse_up": "Scroll up", "mouse_down": "Scroll down",
    "mouse:272": "Left drag", "mouse:273": "Right drag",
    "xf86audioraisevolume": "Vol+ key", "xf86audiolowervolume": "Vol- key",
    "xf86audiomute": "Mute key", "xf86audiomicmute": "Mic key",
    "xf86audioplay": "Play key", "xf86audiopause": "Pause key",
    "xf86audionext": "Next key", "xf86audioprev": "Prev key",
    "xf86audiostop": "Stop key",
}

def shorten(description):
    """Give related binds one shared label so they fit on one line."""
    description = re.sub(r"^(focus|move window|swap window|resize window) (left|right|up|down)$",
                         r"\1", description)
    description = re.sub(r"workspace \d+$", "workspace 1-10", description)
    description = re.sub(r"^move workspace to (left|right|up|down) monitor$",
                         "move workspace to another monitor", description)
    description = re.sub(r"to (previous|next) workspace$", "to prev / next workspace", description)
    if description in ("play / pause", "next track", "previous track", "stop playback"):
        return "media controls"
    if description in ("volume up", "volume down"):
        return "volume up / down"
    if description.startswith("monitor brightness"):
        return "monitor brightness down / up"
    if description == "bring active to top":
        return "cycle next window"
    return description

def modifiers(mask):
    names = []
    for bit, name in [(64, "Super"), (4, "Ctrl"), (8, "Alt"), (1, "Shift")]:
        if mask & bit:
            names.append(name)
    return " + ".join(names)

# label -> {modifiers: [keys]}
entries = {}
for bind in json.load(sys.stdin):
    label = shorten(bind["description"] or "(no description)")
    key = bind["key"]
    if key == "SUPER_L":
        mods, key = "", "Super"
    else:
        mods = modifiers(bind["modmask"])
        key = KEY_NAMES.get(key.lower(), key.upper() if len(key) == 1 else key)
    keys = entries.setdefault(label, {}).setdefault(mods, [])
    if key not in keys:
        keys.append(key)

rows = {name: [] for name in ORDER}
for label, combos in entries.items():
    parts = []
    for mods, keys in combos.items():
        if label.endswith("workspace 1-10"):
            keys = ["1…0"]
        if set("←→↑↓") <= set(keys):
            keys = ["arrows"] + [k for k in keys if k not in "←→↑↓"]
        if {"H", "J", "K", "L"} <= set(keys):
            keys = [k for k in keys if k not in "HJKL"] + ["HJKL"]
        if label == "media controls":
            keys = ["Media keys"]
        joined = " / ".join(keys)
        parts.append(mods + " + " + joined if mods else joined)

    section = "Other"
    for name, pattern in SECTIONS:
        if re.search(pattern, label):
            section = name
            break
    rows[section].append((", ".join(parts), label))

COLUMNS = [["Apps", "Windows", "Workspaces"],
           ["Screenshots", "Sound, media, brightness", "Look", "System",
            "Groups", "Other"]]

columns = []
for sections in COLUMNS:
    column = []
    for section in sections:
        if not rows[section]:
            continue
        # \0...\x1f are rofi row options: headers can't be selected, and "meta"
        # lets a search for the section name match its rows.
        title = html.escape(section.upper())
        column.append(f'<span color="#89b4fa"><b>{title}</b></span>\0nonselectable\x1ftrue')
        for keys, label in rows[section]:
            line = html.escape(f"  {keys:<42} {label}")
            column.append(f"{line}\0meta\x1f{section}")
    columns.append(column)

# rofi fills the left column first, so pad both to the same height
height = max(len(column) for column in columns)
for column in columns:
    column += [" \0nonselectable\x1ftrue"] * (height - len(column))
    print("\n".join(column))
