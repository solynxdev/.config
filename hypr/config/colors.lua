-- Catppuccin Mocha blacks, with the mint accent kept from the Firefox and Zed
-- Everforest palette. The base is Mocha crust rather than Everforest base, so
-- gaps and overlays read black instead of charcoal.
local palette = {
    base     = "11111b",
    surface  = "1e1e2e",
    surface2 = "313244",
    text     = "cdd6f4",
    muted    = "a6adc8",
    faint    = "6c7086",
    line     = "313244",
    accent   = "c4ffb0",
}

-- Lunara's opt-in integration only overrides the two border palette values.
-- With the integration disabled, this file's user-owned palette stays active.
local home = os.getenv("HOME") or ""
local state = os.getenv("XDG_STATE_HOME")
if not state or state == "" then state = home .. "/.local/state" end
local ok, linked = pcall(dofile, state .. "/lunara/hyprland.lua")
if ok and type(linked) == "table" then
    if type(linked.accent) == "string" then palette.accent = linked.accent end
    if type(linked.line) == "string" then palette.line = linked.line end
    palette.lunaraShadowBorders = true
end

function palette.rgba(hex, alpha)
    return "rgba(" .. hex .. (alpha or "ff") .. ")"
end

return palette
