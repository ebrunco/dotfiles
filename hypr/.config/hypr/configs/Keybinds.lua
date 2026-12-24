---@module 'hl'

local mainMod    = "SUPER"
local scriptsDir = os.getenv("HOME") .. "/.config/hypr/scripts"
local userScripts = os.getenv("HOME") .. "/.config/hypr/UserScripts"
local term       = "kitty"
local files      = "kitty -e yazi"

-- ─── Standard ────────────────────────────────────────────────────────────────

-- Super key to launch rofi menu (on release)
hl.bind(mainMod .. " + SUPER_L", hl.dsp.exec_cmd("pkill rofi || rofi -show drun -modi drun,filebrowser,run,window"), { release = true, description = "app launcher (tap Super)" })

hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd('xdg-open "https://"'),   { description = "open default browser" })
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(term),                     { description = "open terminal" })
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd(files),                    { description = "file manager" })

-- Features / Extras
hl.bind(mainMod .. " + ALT + R", hl.dsp.exec_cmd(scriptsDir .. "/Refresh.sh"),            { description = "refresh bar and menus" })
hl.bind(mainMod .. " + ALT + E", hl.dsp.exec_cmd(scriptsDir .. "/RofiEmoji.sh"),          { description = "emoji menu" })
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd("rofi -show window"),                   { description = "window switcher" })
hl.bind(mainMod .. " + ALT + V", hl.dsp.exec_cmd(scriptsDir .. "/ClipManager.sh"),        { description = "clipboard manager" })
hl.bind(mainMod .. " + CTRL + R", hl.dsp.exec_cmd(scriptsDir .. "/RofiThemeSelector.sh"), { description = "rofi theme selector" })
hl.bind(mainMod .. " + CTRL + SHIFT + R",
    hl.dsp.exec_cmd("pkill rofi || true && " .. scriptsDir .. "/RofiThemeSelector-modified.sh"),
    { description = "rofi theme selector (modified)" })

-- Ctrl+Q does nothing (swallow accidental close)
hl.bind("CTRL + Q", hl.dsp.exec_cmd("true"), { description = "blocked (prevents accidental close)" })

hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen_state({ internal = 2, client = 2, action = "toggle" }), { description = "fullscreen (covers waybar)" })
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen_state({ internal = 1, client = 1, action = "toggle" }), { description = "maximize (respects waybar)" })
hl.bind(mainMod .. " + SPACE",     hl.dsp.window.float({ action = "toggle" }),     { description = "float current window" })


-- Waybar
hl.bind(mainMod .. " + CTRL + ALT + B", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"),        { description = "toggle waybar" })
hl.bind(mainMod .. " + CTRL + B",       hl.dsp.exec_cmd(scriptsDir .. "/WaybarStyles.sh"), { description = "waybar styles menu" })
hl.bind(mainMod .. " + ALT + B",        hl.dsp.exec_cmd(scriptsDir .. "/WaybarLayout.sh"), { description = "waybar layout menu" })

-- Neovim (replaces night light toggle)
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("kitty -e nvim"), { description = "neovim" })

-- UserScripts
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(userScripts .. "/RofiBeats.sh"),        { description = "online music" })
hl.bind(mainMod .. " + W",         hl.dsp.exec_cmd(userScripts .. "/WallpaperSelect.sh"),   { description = "select wallpaper" })
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(userScripts .. "/WallpaperEffects.sh"), { description = "wallpaper effects" })
hl.bind("CTRL + ALT + W",          hl.dsp.exec_cmd(userScripts .. "/WallpaperRandom.sh"),  { description = "random wallpaper" })
hl.bind(mainMod .. " + CTRL + O",
    hl.dsp.exec_cmd("hyprctl setprop active opaque toggle"),
    { description = "toggle active window opacity" })
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd(scriptsDir .. "/KeyBinds.sh"),       { description = "show keyboard shortcuts" })
hl.bind(mainMod .. " + ALT + C", hl.dsp.exec_cmd(userScripts .. "/RofiCalc.sh"), { description = "calculator" })

-- Move workspace to monitor
hl.bind(mainMod .. " + CTRL + F9",  hl.dsp.workspace.move({ monitor = "l" }), { description = "move workspace to left monitor" })
hl.bind(mainMod .. " + CTRL + F10", hl.dsp.workspace.move({ monitor = "r" }), { description = "move workspace to right monitor" })
hl.bind(mainMod .. " + CTRL + F11", hl.dsp.workspace.move({ monitor = "u" }), { description = "move workspace to up monitor" })
hl.bind(mainMod .. " + CTRL + F12", hl.dsp.workspace.move({ monitor = "d" }), { description = "move workspace to down monitor" })

-- Dictation: press once to start talking, press again to type the text
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("voxtype record toggle"), { description = "dictate (press to start / stop)" })

-- ─── System ──────────────────────────────────────────────────────────────────

hl.bind("CTRL + ALT + Delete",    hl.dsp.exit(),               { description = "exit Hyprland" })
hl.bind(mainMod .. " + C",        hl.dsp.window.close(),       { description = "close active window" })
hl.bind(mainMod .. " + SHIFT + C",
    hl.dsp.exec_cmd(scriptsDir .. "/KillActiveProcess.sh"),
    { description = "terminate active process" })
hl.bind("CTRL + ALT + P", hl.dsp.exec_cmd(scriptsDir .. "/Wlogout.sh"),              { description = "powermenu" })
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("swaync-client -t -sw"),         { description = "notification panel" })

-- ─── Layout: Master ──────────────────────────────────────────────────────────

hl.bind(mainMod .. " + CTRL + D",      hl.dsp.layout("removemaster"),   { description = "remove master" })
hl.bind(mainMod .. " + I",             hl.dsp.layout("addmaster"),      { description = "add master" })
hl.bind(mainMod .. " + CTRL + RETURN", hl.dsp.layout("swapwithmaster"), { description = "swap with master" })

-- ─── Layout: Dwindle ─────────────────────────────────────────────────────────

hl.bind(mainMod .. " + SHIFT + I", hl.dsp.layout("togglesplit"), { description = "toggle split (dwindle)" })
hl.bind(mainMod .. " + P",         hl.dsp.window.pseudo(),       { description = "toggle pseudo (dwindle)" })


-- ─── Cycle Windows ───────────────────────────────────────────────────────────

hl.bind("ALT + tab", hl.dsp.window.cycle_next(),    { description = "cycle next window" })
hl.bind("ALT + tab", hl.dsp.window.bring_to_top(),  { description = "bring active to top" })

-- ─── Special Keys ────────────────────────────────────────────────────────────

hl.bind("xf86audioraisevolume",       hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --inc"),        { locked = true, repeating = true, description = "volume up" })
hl.bind(mainMod .. " + F3",           hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --inc"),        { locked = true, repeating = true, description = "volume up" })
hl.bind("xf86audiolowervolume",       hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --dec"),        { locked = true, repeating = true, description = "volume down" })
hl.bind(mainMod .. " + F2",           hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --dec"),        { locked = true, repeating = true, description = "volume down" })
hl.bind("xf86AudioMicMute",           hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --toggle-mic"), { locked = true, description = "mute microphone" })
hl.bind("xf86audiomute",             hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --toggle"),      { locked = true, description = "mute audio" })
hl.bind(mainMod .. " + F1",           hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --toggle"),     { locked = true, description = "mute audio" })

-- Monitor brightness (DDC/CI). Not repeating: ddcutil is slow and held keys would pile up.
hl.bind(mainMod .. " + F4", hl.dsp.exec_cmd("ddcutil setvcp 10 - 10"), { locked = true, description = "monitor brightness down" })
hl.bind(mainMod .. " + F5", hl.dsp.exec_cmd("ddcutil setvcp 10 + 10"), { locked = true, description = "monitor brightness up" })

-- Media controls
hl.bind("xf86AudioPause",     hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --pause"), { locked = true, description = "play / pause" })
hl.bind("xf86AudioPlay",      hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --pause"), { locked = true, description = "play / pause" })
hl.bind("xf86AudioNext",      hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --nxt"),   { locked = true, description = "next track" })
hl.bind("xf86AudioPrev",      hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --prv"),   { locked = true, description = "previous track" })
hl.bind("xf86audiostop",      hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --stop"),  { locked = true, description = "stop playback" })

-- ─── Screenshots ─────────────────────────────────────────────────────────────

hl.bind(mainMod .. " + Print",             hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --now"),    { description = "screenshot now" })
hl.bind(mainMod .. " + SHIFT + Print",     hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --area"),   { description = "screenshot (area)" })
hl.bind(mainMod .. " + CTRL + Print",      hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in5"),    { description = "screenshot in 5s" })
hl.bind(mainMod .. " + CTRL + SHIFT + Print", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in10"), { description = "screenshot in 10s" })
hl.bind(mainMod .. " + SHIFT + D",         hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --active"), { description = "screenshot active window" })
hl.bind(mainMod .. " + SHIFT + S",         hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --swappy"), { description = "screenshot (swappy)" })

-- ─── Resize ──────────────────────────────────────────────────────────────────

hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.resize({ x = -50, y = 0 }),  { repeating = true, description = "resize window left" })
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 50,  y = 0 }),  { repeating = true, description = "resize window right" })
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.resize({ x = 0,   y = -50 }), { repeating = true, description = "resize window up" })
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.resize({ x = 0,   y = 50 }),  { repeating = true, description = "resize window down" })

-- ─── Move Windows ────────────────────────────────────────────────────────────

hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.move({ direction = "l" }), { description = "move window left" })
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "r" }), { description = "move window right" })
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.move({ direction = "u" }), { description = "move window up" })
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.move({ direction = "d" }), { description = "move window down" })

hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.move({ direction = "l" }), { description = "move window left" })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.move({ direction = "r" }), { description = "move window right" })
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.move({ direction = "u" }), { description = "move window up" })
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.move({ direction = "d" }), { description = "move window down" })

-- ─── Swap Windows ────────────────────────────────────────────────────────────

hl.bind(mainMod .. " + ALT + left",  hl.dsp.window.swap({ direction = "l" }), { description = "swap window left" })
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.swap({ direction = "r" }), { description = "swap window right" })
hl.bind(mainMod .. " + ALT + up",    hl.dsp.window.swap({ direction = "u" }), { description = "swap window up" })
hl.bind(mainMod .. " + ALT + down",  hl.dsp.window.swap({ direction = "d" }), { description = "swap window down" })

hl.bind(mainMod .. " + ALT + H", hl.dsp.window.swap({ direction = "l" }), { description = "swap window left" })
hl.bind(mainMod .. " + ALT + L", hl.dsp.window.swap({ direction = "r" }), { description = "swap window right" })
hl.bind(mainMod .. " + ALT + K", hl.dsp.window.swap({ direction = "u" }), { description = "swap window up" })
hl.bind(mainMod .. " + ALT + J", hl.dsp.window.swap({ direction = "d" }), { description = "swap window down" })

-- ─── Groups ──────────────────────────────────────────────────────────────────

hl.bind(mainMod .. " + G",          hl.dsp.group.toggle(),           { description = "toggle group" })
hl.bind(mainMod .. " + Tab",        hl.dsp.group.next(),             { description = "change group forward" })
hl.bind(mainMod .. " + CTRL + tab", hl.dsp.group.next(),             { description = "change active in group (forward)" })
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.group.prev(),            { description = "change group back" })

-- Move window into/out of group (these override the move-window-direction binds above for CTRL+H/K/L)
hl.bind(mainMod .. " + CTRL + K", hl.dsp.group.move_window({ direction = "l" }), { description = "move left into group" })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.group.move_window({ direction = "r" }), { description = "move right into group" })
hl.bind(mainMod .. " + CTRL + H", hl.dsp.group.move_window(),                    { description = "move active out of group" })

-- ─── Focus ───────────────────────────────────────────────────────────────────

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }),  { description = "focus left" })
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }), { description = "focus right" })
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }),    { description = "focus up" })
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }),  { description = "focus down" })

hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }),  { description = "focus left" })
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }), { description = "focus right" })
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }),    { description = "focus up" })
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }),  { description = "focus down" })

-- ─── Workspaces ──────────────────────────────────────────────────────────────

hl.bind(mainMod .. " + tab",         hl.dsp.focus({ workspace = "m+1" }), { description = "next workspace" })
hl.bind(mainMod .. " + SHIFT + tab", hl.dsp.focus({ workspace = "m-1" }), { description = "previous workspace" })

-- Special workspace
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.window.move({ workspace = "special" }), { description = "move to special workspace" })
hl.bind(mainMod .. " + U",         hl.dsp.workspace.toggle_special(),              { description = "toggle special workspace" })

-- Switch workspaces 1–10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i }),                      { description = "workspace " .. i })
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }),                { description = "move to workspace " .. i })
    hl.bind(mainMod .. " + CTRL + " .. key,      hl.dsp.window.move({ workspace = i, follow = false }), { description = "move silently to workspace " .. i })
end

-- Navigate by relative offset with brackets / comma / period
hl.bind(mainMod .. " + SHIFT + bracketleft",  hl.dsp.window.move({ workspace = "-1" }),                { description = "move to previous workspace" })
hl.bind(mainMod .. " + SHIFT + bracketright", hl.dsp.window.move({ workspace = "+1" }),                { description = "move to next workspace" })
hl.bind(mainMod .. " + SHIFT + comma",        hl.dsp.window.move({ workspace = "-1" }),                { description = "move to previous workspace" })
hl.bind(mainMod .. " + SHIFT + period",       hl.dsp.window.move({ workspace = "+1" }),                { description = "move to next workspace" })

hl.bind(mainMod .. " + CTRL + bracketleft",   hl.dsp.window.move({ workspace = "-1", follow = false }), { description = "move silently to previous workspace" })
hl.bind(mainMod .. " + CTRL + bracketright",  hl.dsp.window.move({ workspace = "+1", follow = false }), { description = "move silently to next workspace" })
hl.bind(mainMod .. " + CTRL + comma",         hl.dsp.window.move({ workspace = "-1", follow = false }), { description = "move silently to previous workspace" })
hl.bind(mainMod .. " + CTRL + period",        hl.dsp.window.move({ workspace = "+1", follow = false }), { description = "move silently to next workspace" })

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e+1" }), { description = "next workspace" })
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }), { description = "previous workspace" })
hl.bind(mainMod .. " + period",     hl.dsp.focus({ workspace = "+1" }),  { description = "next workspace (create if needed)" })
hl.bind(mainMod .. " + comma",      hl.dsp.focus({ workspace = "e-1" }), { description = "previous workspace" })

-- ─── Move / Resize with Mouse ────────────────────────────────────────────────

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true, description = "move window" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "resize window" })
