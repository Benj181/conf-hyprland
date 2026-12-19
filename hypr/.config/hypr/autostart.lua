-- ~/.config/hypr/autostart.lua

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("discord --start-minimized")
    -- CPUs 0-15 are the i7-13700K's P-cores; games inherit this, and frametimes
    -- spike when their threads land on the E-cores (16-23).
    hl.exec_cmd("taskset -c 0-15 steam -silent")
    hl.exec_cmd("easyeffects --hide-window --service-mode")
end)
