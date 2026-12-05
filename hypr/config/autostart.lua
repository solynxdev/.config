local vars = require("config.variables")

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprctl setcursor " .. vars.cursorTheme .. " " .. vars.cursorSize)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme " .. vars.cursorTheme)
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size " .. vars.cursorSize)

    hl.exec_cmd("mpris-proxy")

    hl.exec_cmd("command -v cliphist >/dev/null && wl-paste --type text --watch cliphist store")
    hl.exec_cmd("command -v cliphist >/dev/null && wl-paste --type image --watch cliphist store")

    hl.exec_cmd("command -v mako >/dev/null && mako")
    hl.exec_cmd("command -v hypridle >/dev/null && hypridle")

    hl.exec_cmd("command -v lunara >/dev/null && lunara start")
end)
