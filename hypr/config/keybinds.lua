local vars = require("config.variables")
local smw = package.loaded["plugins.split-monitor-workspaces"]

local mod = "SUPER"
local count = vars.workspaceCount
local columns = vars.workspaceColumns

local locked = { locked = true }
local repeating = { repeating = true }
local locked_repeating = { locked = true, repeating = true }

-- Editable binds. Lunara writes config/keybinds.local.lua from its Settings >
-- Keybinds menu; that file unbinds and rebinds these ids so the dispatcher is
-- never duplicated outside this file.
_G.LunaraBinds = _G.LunaraBinds or {}

local function keybind(id, combo, action, opts)
    _G.LunaraBinds[id] = { combo = combo, action = action, opts = opts }
    return hl.bind(combo, action, opts)
end

-- The plugin numbers workspaces 1..count within each monitor, while Hyprland
-- stores the absolute id. Modulo gives the index inside the current monitor's
-- range, so the grid behaves the same on DP-3 (1..100) and HDMI-A-1 (101..200).
local function current_index()
    local ws = hl.get_active_workspace()
    if not ws or not ws.id or ws.id < 1 then return 1 end
    return (ws.id - 1) % count + 1
end

local function focus_index(index)
    local target = tostring(index)
    if smw then
        smw.workspace(target)()
    else
        hl.dispatch(hl.dsp.focus({ workspace = target }))
    end
end

local function move_index(index)
    local target = tostring(index)
    if smw then
        smw.move_to_workspace_silent(target)()
        focus_index(target)
    else
        hl.dispatch(hl.dsp.window.move({ workspace = target, follow = true }))
    end
end

local function cycle_workspace(direction)
    if smw then
        return smw.cycle_workspaces(direction)
    end
    local target = direction == "prev" and "m-1" or "m+1"
    return hl.dsp.focus({ workspace = target })
end

local function focus_column(column)
    return function()
        local group = math.floor((current_index() - 1) / columns)
        focus_index(group * columns + column)
    end
end

local function move_column(column)
    return function()
        local group = math.floor((current_index() - 1) / columns)
        move_index(group * columns + column)
    end
end

local function focus_group(group)
    return function()
        local column = (current_index() - 1) % columns + 1
        focus_index(group * columns + column)
    end
end

local function move_group(group)
    return function()
        local column = (current_index() - 1) % columns + 1
        move_index(group * columns + column)
    end
end

for i = 1, columns do
    local key = tostring(i % columns)
    hl.bind(mod .. " + " .. key, focus_column(i))
    hl.bind(mod .. " + SHIFT + " .. key, move_column(i))
    hl.bind("CTRL + " .. mod .. " + " .. key, focus_group(i - 1))
    hl.bind("CTRL + " .. mod .. " + SHIFT + " .. key, move_group(i - 1))
end

hl.bind(mod .. " + Page_Up", cycle_workspace("prev"), repeating)
hl.bind(mod .. " + Page_Down", cycle_workspace("next"), repeating)
hl.bind(mod .. " + mouse_up", cycle_workspace("prev"))
hl.bind(mod .. " + mouse_down", cycle_workspace("next"))

local function focus_group_relative(delta)
    return function()
        local target = current_index() + delta
        if target >= 1 and target <= count then
            focus_index(target)
        end
    end
end

hl.bind("CTRL + " .. mod .. " + left", cycle_workspace("prev"), repeating)
hl.bind("CTRL + " .. mod .. " + right", cycle_workspace("next"), repeating)
hl.bind("CTRL + " .. mod .. " + mouse_up", focus_group_relative(-columns))
hl.bind("CTRL + " .. mod .. " + mouse_down", focus_group_relative(columns))

hl.bind(mod .. " + S", function() focus_index("empty") end)
hl.bind(mod .. " + SHIFT + S", function() move_index("empty") end)

keybind("launcher", mod .. " + SPACE", hl.dsp.exec_cmd(vars.launcher))

keybind("terminal", mod .. " + E", hl.dsp.exec_cmd(vars.terminal))
keybind("browser", mod .. " + A", hl.dsp.exec_cmd(vars.browser))
keybind("editor", mod .. " + C", hl.dsp.exec_cmd(vars.editor))
keybind("files", mod .. " + W", hl.dsp.exec_cmd(vars.fileExplorer))
keybind("audio", mod .. " + ALT + V", hl.dsp.exec_cmd(vars.audio))

keybind("clipboard", mod .. " + V", hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"))

keybind("lock", mod .. " + L", hl.dsp.exec_cmd(vars.lock))
keybind("suspend", mod .. " + SHIFT + L", hl.dsp.exec_cmd("systemctl suspend"), locked)

keybind("screenshot", "Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
keybind("screenshot-screen", mod .. " + Print", hl.dsp.exec_cmd("grim - | wl-copy"))

hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind("CTRL + " .. mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mod .. " + P", hl.dsp.window.pin())

for _, dir in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mod .. " + " .. dir, hl.dsp.focus({ direction = dir }), repeating)
    hl.bind(mod .. " + SHIFT + " .. dir, hl.dsp.window.move({ direction = dir }), repeating)
end

local function resize(x_percent, y_percent)
    return function()
        local win = hl.get_active_window()
        if not win or not win.size then
            hl.dispatch(hl.dsp.no_op())
            return
        end
        hl.dispatch(hl.dsp.window.resize({
            x = win.size.x * x_percent / 100,
            y = win.size.y * y_percent / 100,
            relative = true,
        }))
    end
end

hl.bind(mod .. " + Minus", resize(-10, 0), repeating)
hl.bind(mod .. " + Equal", resize(10, 0), repeating)
hl.bind(mod .. " + SHIFT + Minus", resize(0, -10), repeating)
hl.bind(mod .. " + SHIFT + Equal", resize(0, 10), repeating)

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

keybind("group-toggle", mod .. " + Comma", hl.dsp.group.toggle())
keybind("group-lock", mod .. " + SHIFT + Comma", hl.dsp.group.lock())
hl.bind(mod .. " + U", hl.dsp.window.move({ out_of_group = true }))

hl.bind("ALT + TAB", hl.dsp.window.cycle_next(), repeating)
hl.bind("SHIFT + ALT + TAB", hl.dsp.window.cycle_next({ next = false }), repeating)
hl.bind(mod .. " + SHIFT + bracketright", hl.dsp.window.cycle_next(), repeating)
hl.bind(mod .. " + SHIFT + bracketleft", hl.dsp.window.cycle_next({ next = false }), repeating)

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), locked)
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), locked)
hl.bind("XF86AudioStop", hl.dsp.exec_cmd("playerctl stop"), locked)

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), locked)
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), locked)
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ " .. vars.volumeStep .. "%+"),
    locked_repeating
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ " .. vars.volumeStep .. "%-"),
    locked_repeating
)

hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"), locked)
hl.bind(mod .. " + SHIFT + Q", hl.dsp.exit(), locked)

-- A clean tap on Super opens the launcher. Any other key while Super is held
-- marks the press as a chord, so SUPER+SPACE does not also trigger the tap.
local superKeyCodes = { [133] = true, [134] = true }
local heldSuper = {}
local superChord = false

local function superDown()
    for _, down in pairs(heldSuper) do
        if down then return true end
    end
    return false
end

hl.on("input.keyboard.key", function(code, _, state)
    if superKeyCodes[code] then
        heldSuper[code] = state ~= 0
        if state == 0 and not superChord and not superDown() then
            hl.dispatch(hl.dsp.exec_cmd(vars.launcher))
        end
        if not superDown() then superChord = false end
        return
    end

    if state == 1 and superDown() then
        superChord = true
    end
end)

-- Lunara's keybind menu writes this module. Keep it last so its unbinds can
-- see every editable bind registered above. loadfile re-reads it on every
-- reload; require would serve the copy cached at session start.
local lunaraLocal = package.searchpath("config/keybinds.local", package.path, "/")
if not lunaraLocal then return end

local lunaraChunk, lunaraErr = loadfile(lunaraLocal)
if lunaraChunk then
    local ok, err = pcall(lunaraChunk)
    if not ok then
        hl.notification.create({ text = "Lunara keybinds: " .. tostring(err), timeout = 6000 })
    end
else
    hl.notification.create({ text = "Lunara keybinds: " .. tostring(lunaraErr), timeout = 6000 })
end


