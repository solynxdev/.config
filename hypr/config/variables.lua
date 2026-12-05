local colors = require("config.colors")

return {
    colors = colors,

    -- Applications
    terminal     = "kitty",
    browser      = "zen-browser",
    editor       = "if command -v zeditor >/dev/null; then zeditor; else zed; fi",
    fileExplorer = "nautilus --new-window",
    audio        = "pavucontrol",
    launcher     = "lunara launcher || fuzzel",
    lock         = "lunara lock || hyprlock",

    -- Workspace grid: 100 slots per monitor, laid out as 10 columns by 10 groups.
    workspaceCount   = 100,
    workspaceColumns = 10,

    -- Look
    borderSize  = 2,
    gapIn       = 4,
    gapOut      = 8,
    rounding    = 24,
    cursorTheme = "Vision-White",
    cursorSize  = 24,

    -- Volume
    volumeStep = 10,
}
