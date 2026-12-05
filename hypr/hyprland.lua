local home = os.getenv("HOME")
local hypr = (os.getenv("XDG_CONFIG_HOME") or home .. "/.config") .. "/hypr"

package.path = package.path
    .. ";" .. hypr .. "/?.lua"
    .. ";" .. hypr .. "/?/init.lua"

local vars = require("config.variables")

require("config.env")
require("config.autostart")
local monitorPriority = require("config.monitors")
require("config.settings")
require("config.rules")

if package.searchpath("plugins.split-monitor-workspaces", package.path) then
    local smw = require("plugins.split-monitor-workspaces")
    smw.setup({
        workspace_count = vars.workspaceCount,
        enable_persistent_workspaces = false,
        enable_wrapping = false,
        monitor_priority = monitorPriority,
    })

    -- setup() registers config.reloaded and monitor.added while the compositor is
    -- still starting, before the monitors exist. Map them once the session is up.
    -- The guard skips this after an ordinary reload, where the plugin already
    -- remapped with the monitors present. Poll instead of using a fixed delay so
    -- the mapping lands as soon as the monitors appear.
    local remapTimer
    local function remap_workspaces_if_needed()
        local ok, globals = pcall(require, "plugins.split-monitor-workspaces.lua.globals")
        if not ok then return end

        if next(globals.monitor_workspace_map) ~= nil then
            if remapTimer then remapTimer:set_enabled(false) end
            return
        end

        if #hl.get_monitors() == 0 then return end

        local ok2, monitors = pcall(require, "plugins.split-monitor-workspaces.lua.monitors")
        if not ok2 then return end
        monitors.remap_all_monitors()
        if remapTimer then remapTimer:set_enabled(false) end
    end

    hl.on("hyprland.start", remap_workspaces_if_needed)
    remapTimer = hl.timer(remap_workspaces_if_needed, { timeout = 200, type = "repeat" })
end

local hg = require("config.hyprglass")

require("config.keybinds")
