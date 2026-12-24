---@module 'hl'

local scriptsDir  = os.getenv("HOME") .. "/.config/hypr/scripts"
local userScripts = os.getenv("HOME") .. "/.config/hypr/UserScripts"

hl.on("hyprland.start", function()
    hl.exec_cmd("mkdir -p " .. os.getenv("HOME") .. "/.config/hypr/wallpaper_effects")
    hl.exec_cmd("awww-daemon --format xrgb")
    -- poll until awww-daemon is ready (usually <300ms), then restore cached wallpaper
    hl.exec_cmd("sh -c 'for i in 1 2 3 4 5 6 7 8 9 10; do awww query >/dev/null 2>&1 && break; sleep 0.1; done; awww restore'")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd(scriptsDir .. "/KeybindsLayoutInit.sh")
    hl.exec_cmd("udiskie &")
    hl.exec_cmd(scriptsDir .. "/Polkit.sh")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("nm-tray")
    hl.exec_cmd("swaync")
    hl.exec_cmd("waybar")
    hl.exec_cmd("qs -c overview")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd(scriptsDir .. "/Hyprsunset.sh init")
    hl.exec_cmd("blueman-applet")
end)
