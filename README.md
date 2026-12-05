# Dotfiles

Copy these files into `~/.config` (or `$XDG_CONFIG_HOME`) with the corresponding apps installed. Merge them into an existing config directory so your local files stay in place. The desktop settings target Linux and the Lua version of Hyprland.

- **Hyprland** uses each display's preferred mode and automatic placement. Put any machine-specific monitor rules in `hypr/config/monitors.local.lua`. The standard workspace bindings work with Hyprland alone. To get independent workspace grids per monitor, clone [split-monitor-workspaces](https://github.com/zjeffer/split-monitor-workspaces) into `hypr/plugins/split-monitor-workspaces`.
- **Lunara** can regenerate its themes after installation. Lunara loads `lunara/config.json` directly. Copy your wallpaper files to the equivalent folder under your new home directory or pick a new wallpaper in Lunara. Open or restart apps after the first theme export.
- **Neovim** downloads its LazyVim plugins on first launch. Terminal and launcher configs use JetBrainsMono Nerd Font.
