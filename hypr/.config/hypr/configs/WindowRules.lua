---@module 'hl'

-- Suppress maximize requests from all apps (prevents apps from auto-maximizing on open)
hl.window_rule({ name = "suppress-maximize-events", match = { class = ".*" }, suppress_event = "maximize" })

-- Thicker border on focused window
hl.window_rule({ match = { focus = true }, border_size = 3 })

-- ─── Tags ────────────────────────────────────────────────────────────────────

-- browser
hl.window_rule({ match = { class = "^([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr|[Ff]irefox-bin)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Gg]oogle-chrome(-beta|-dev|-unstable)?)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^(chrome-.+-Default)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Cc]hromium)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Mm]icrosoft-edge(-stable|-beta|-dev|-unstable))$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^(Brave-browser(-beta|-dev|-unstable)?)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Tt]horium-browser|[Cc]achy-browser)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^(zen-alpha|zen)$" }, tag = "+browser" })

-- notif
hl.window_rule({ match = { class = "^(swaync-control-center|swaync-notification-window|swaync-client|class)$" }, tag = "+notif" })

-- KooL settings
hl.window_rule({ match = { title = "^(KooL Quick Cheat Sheet)$" }, tag = "+KooL_Cheat" })
hl.window_rule({ match = { title = "^(KooL Hyprland Settings)$" }, tag = "+KooL_Settings" })
hl.window_rule({ match = { class = "^(nwg-displays|nwg-look)$" }, tag = "+KooL-Settings" })

-- terminal
hl.window_rule({ match = { class = "^(Alacritty|kitty|kitty-dropterm)$" }, tag = "+terminal" })

-- email
hl.window_rule({ match = { class = "^([Tt]hunderbird|org.gnome.Evolution)$" }, tag = "+email" })
hl.window_rule({ match = { class = "^(eu.betterbird.Betterbird)$" }, tag = "+email" })

-- projects
hl.window_rule({ match = { class = "^(codium|codium-url-handler|VSCodium)$" }, tag = "+projects" })
hl.window_rule({ match = { class = "^(VSCode|code|code-url-handler)$" }, tag = "+projects" })
hl.window_rule({ match = { class = "^(jetbrains-.+)$" }, tag = "+projects" })

-- screenshare
hl.window_rule({ match = { class = "^(com.obsproject.Studio)$" }, tag = "+screenshare" })

-- im
hl.window_rule({ match = { class = "^([Dd]iscord|[Ww]ebCord|[Vv]esktop)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^([Ff]erdium)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^([Ww]hatsapp-for-linux)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^(ZapZap|com.rtosta.zapzap)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^(org.telegram.desktop|io.github.tdesktop_x64.TDesktop)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^(teams-for-linux)$" }, tag = "+im" })
hl.window_rule({ match = { class = "^(im.riot.Riot|Element)$" }, tag = "+im" })

-- games
hl.window_rule({ match = { class = "^(gamescope)$" }, tag = "+games" })
hl.window_rule({ match = { class = "^(steam_app_\\d+)$" }, tag = "+games" })

-- gamestore
hl.window_rule({ match = { class = "^([Ss]team)$" }, tag = "+gamestore" })
hl.window_rule({ match = { title = "^([Ll]utris)$" }, tag = "+gamestore" })
hl.window_rule({ match = { class = "^(com.heroicgameslauncher.hgl)$" }, tag = "+gamestore" })

-- file-manager
hl.window_rule({ match = { class = "^([Tt]hunar|org.gnome.Nautilus|[Pp]cmanfm-qt)$" }, tag = "+file-manager" })
hl.window_rule({ match = { class = "^(app.drey.Warp)$" }, tag = "+file-manager" })

-- wallpaper
hl.window_rule({ match = { class = "^([Ww]aytrogen)$" }, tag = "+wallpaper" })

-- multimedia
hl.window_rule({ match = { class = "^([Aa]udacious)$" }, tag = "+multimedia" })

-- multimedia-video
hl.window_rule({ match = { class = "^([Mm]pv|vlc)$" }, tag = "+multimedia_video" })

-- settings
hl.window_rule({ match = { title = "^(ROG Control)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(wihotspot(-gui)?)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^([Bb]aobab|org.gnome.[Bb]aobab)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(gnome-disks|wihotspot(-gui)?)$" }, tag = "+settings" })
hl.window_rule({ match = { title = "Kvantum Manager" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(file-roller|org.gnome.FileRoller)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(nm-applet|nm-connection-editor|blueman-manager)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(qt5ct|qt6ct|[Yy]ad)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "xdg-desktop-portal-gtk" }, tag = "+settings" })
hl.window_rule({ match = { class = "^(org.kde.polkit-kde-authentication-agent-1)$" }, tag = "+settings" })
hl.window_rule({ match = { class = "^([Rr]ofi)$" }, tag = "+settings" })

-- viewer
hl.window_rule({ match = { class = "^(gnome-system-monitor|org.gnome.SystemMonitor|io.missioncenter.MissionCenter)$" }, tag = "+viewer" })
hl.window_rule({ match = { class = "^(evince)$" }, tag = "+viewer" })
hl.window_rule({ match = { class = "^(eog|org.gnome.Loupe)$" }, tag = "+viewer" })

-- ─── Special overrides ───────────────────────────────────────────────────────

hl.window_rule({ match = { tag = "multimedia_video" }, no_blur = true })
hl.window_rule({ match = { tag = "multimedia_video" }, opacity = "1.0" })

-- ─── Position ────────────────────────────────────────────────────────────────

hl.window_rule({ match = { tag = "KooL_Cheat" }, center = true })
hl.window_rule({ match = { class = "^([Tt]hunar)$", title = "^(?!.*[Tt]hunar).*$" }, center = true })
hl.window_rule({ match = { title = "^(ROG Control)$" }, center = true })
hl.window_rule({ match = { tag = "KooL-Settings" }, center = true })
hl.window_rule({ match = { title = "^(Keybindings)$" }, center = true })
hl.window_rule({ match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$" }, center = true })
hl.window_rule({ match = { class = "^([Ww]hatsapp-for-linux|ZapZap|com.rtosta.zapzap)$" }, center = true })
hl.window_rule({ match = { class = "^([Ff]erdium)$" }, center = true })
hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, move = "72% 7%" })

-- idle inhibit for fullscreen apps
hl.window_rule({ match = { fullscreen = true }, idle_inhibit = "fullscreen" })

-- ─── Float ───────────────────────────────────────────────────────────────────

hl.window_rule({ match = { tag = "KooL_Cheat" }, float = true })
hl.window_rule({ match = { tag = "wallpaper" }, float = true })
hl.window_rule({ match = { tag = "settings" }, float = true })
hl.window_rule({ match = { tag = "viewer" }, float = true })
hl.window_rule({ match = { tag = "KooL-Settings" }, float = true })
hl.window_rule({ match = { class = "([Zz]oom|onedriver|onedriver-launcher)" }, float = true })
hl.window_rule({ match = { class = "org.gnome.Calculator", title = "Calculator" }, float = true })
hl.window_rule({ match = { class = "^(mpv|com.github.rafostar.Clapper)$" }, float = true })
hl.window_rule({ match = { class = "^([Qq]alculate-gtk)$" }, float = true })
hl.window_rule({ match = { class = "^([Ff]erdium)$" }, float = true })
hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, float = true })

-- float popups / dialogues
hl.window_rule({ match = { title = "^(Authentication Required)$" }, float = true, center = true })
hl.window_rule({ match = { class = "^(codium|codium-url-handler|VSCodium)$", title = "^(?!.*codium|.*VSCodium).*$" }, float = true })
hl.window_rule({ match = { class = "^(com.heroicgameslauncher.hgl)$", title = "^(?!Heroic Games Launcher).*$" }, float = true })
hl.window_rule({ match = { class = "^([Ss]team)$", title = "^(?![Ss]team).*$" }, float = true })
hl.window_rule({ match = { class = "^([Tt]hunar)$", title = "^(?!.*[Tt]hunar).*$" }, float = true })

hl.window_rule({ match = { title = "^(Add Folder to Workspace)$" }, float = true, size = "monitor_w*0.7 monitor_h*0.6", center = true })
hl.window_rule({ match = { title = "^(Save As)$" }, float = true, size = "monitor_w*0.7 monitor_h*0.6", center = true })
hl.window_rule({ match = { initial_title = "Open Files" }, float = true, size = "monitor_w*0.7 monitor_h*0.6" })
hl.window_rule({ match = { title = "^(SDDM Background)$" }, float = true, center = true, size = "monitor_w*0.16 monitor_h*0.12" })
hl.window_rule({ match = { class = "^(yad)$", title = "^(YAD)$" }, float = true, center = true, size = "monitor_w*0.2 monitor_h*0.2" })

-- ─── Opacity ─────────────────────────────────────────────────────────────────

hl.window_rule({ match = { tag = "browser" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "projects" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "im" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "multimedia" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "file-manager" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "terminal" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "settings" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "viewer" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "wallpaper" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { class = "^(gedit|org.gnome.TextEditor|mousepad)$" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { class = "^(deluge)$" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { class = "^(seahorse)$" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, opacity = "1.0 1.0" })

-- ─── Size ────────────────────────────────────────────────────────────────────

hl.window_rule({ match = { tag = "KooL_Cheat" }, size = "monitor_w*0.65 monitor_h*0.9" })
hl.window_rule({ match = { tag = "wallpaper" }, size = "monitor_w*0.7 monitor_h*0.7" })
hl.window_rule({ match = { tag = "settings" }, size = "monitor_w*0.7 monitor_h*0.7" })
hl.window_rule({ match = { class = "^([Ww]hatsapp-for-linux|ZapZap|com.rtosta.zapzap)$" }, size = "monitor_w*0.6 monitor_h*0.7" })
hl.window_rule({ match = { class = "^([Ff]erdium)$" }, size = "monitor_w*0.6 monitor_h*0.7" })

-- ─── Pinning ─────────────────────────────────────────────────────────────────

hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, pin = true, keep_aspect_ratio = true })

-- ─── Blur & Fullscreen ───────────────────────────────────────────────────────

hl.window_rule({ match = { tag = "games" }, no_blur = true, fullscreen = 0 })
hl.window_rule({ match = { tag = "games" }, fullscreen = 0 })

-- IntelliJ: suppress phantom focus on hover popups
hl.window_rule({ match = { class = "^(jetbrains-.*)$" }, no_initial_focus = true })
hl.window_rule({ match = { title = "^(wind.*)$" }, no_initial_focus = true })

-- ─── Layer Rules ─────────────────────────────────────────────────────────────

hl.layer_rule({ match = { namespace = "rofi" }, blur = true })
hl.layer_rule({ match = { namespace = "notifications" }, blur = true })
hl.layer_rule({ match = { namespace = "quickshell:overview" }, blur = true })
hl.layer_rule({ match = { namespace = "quickshell:overview" }, ignore_alpha = 0.5 })
