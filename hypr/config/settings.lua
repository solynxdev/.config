local vars = require("config.variables")
local c = vars.colors
local lunaraShadowBorders = c.lunaraShadowBorders == true

hl.config({
    general = {
        border_size = lunaraShadowBorders and 0 or vars.borderSize,
        gaps_in = vars.gapIn,
        gaps_out = vars.gapOut,
        float_gaps = vars.gapOut,
        resize_on_border = true,
        extend_border_grab_area = 12,
        hover_icon_on_border = false,
        layout = "dwindle",
        col = {
            active_border = lunaraShadowBorders and c.rgba(c.accent, "00") or c.rgba(c.accent),
            inactive_border = lunaraShadowBorders and c.rgba(c.line, "00") or c.rgba(c.line),
        },
    },

    decoration = {
        rounding = vars.rounding,

        rounding_power = 4.0,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        dim_inactive = false,
        -- With borders off, shadow weight is the focus cue: active windows get
        -- a denser halo, inactive windows recede without changing colour.
        shadow = lunaraShadowBorders and {
            enabled = true,
            color = c.rgba(c.base, "b3"),
            color_inactive = c.rgba(c.base, "80"),
            range = 12,
            render_power = 3,
        } or { enabled = false },

        blur = {
            enabled = true,
            size = 10,
            passes = 3,
            ignore_opacity = true,
            new_optimizations = true,
            xray = false,
            noise = 0.0,
            contrast = 1.0,
            brightness = 1.0,
            vibrancy = 0.24,
            vibrancy_darkness = 0.12,
        },
    },

    input = {
        kb_layout = "us",
        accel_profile = "flat",
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            scroll_factor = 0.3,
        },
    },

    gestures = {
        workspace_swipe_distance = 700,
        workspace_swipe_cancel_ratio = 0.15,
        workspace_swipe_min_speed_to_force = 5,
        workspace_swipe_direction_lock = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_create_new = false,
    },

    dwindle = {
        preserve_split = true,
    },

    group = {
        groupbar = { enabled = false },
        col = {
            border_active = lunaraShadowBorders and c.rgba(c.accent, "00") or c.rgba(c.accent),
            border_inactive = lunaraShadowBorders and c.rgba(c.faint, "00") or c.rgba(c.faint),
            border_locked_active = lunaraShadowBorders and c.rgba(c.accent, "00") or c.rgba(c.accent),
            border_locked_inactive = lunaraShadowBorders and c.rgba(c.faint, "00") or c.rgba(c.faint),
        },
    },

    misc = {
        font_family = "JetBrainsMono Nerd Font",
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        focus_on_activate = false,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
    },

    binds = {
        workspace_back_and_forth = false,
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.curve("quickOut", { type = "bezier", points = { {0.16, 1}, {0.3, 1} } })

-- Speeds are durations in deciseconds: 4 = 400ms, 3 = 300ms, 2.3 = 230ms.
hl.animation({ leaf = "global", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 4, bezier = "quickOut" })
hl.animation({ leaf = "windows", enabled = true, speed = 4, bezier = "quickOut", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, bezier = "quickOut", style = "popin 92%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "quickOut", style = "popin 92%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 4, bezier = "quickOut" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 4, bezier = "quickOut" })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "quickOut" })
hl.animation({ leaf = "layers", enabled = true, speed = 4, bezier = "quickOut" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "quickOut", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 4, bezier = "quickOut", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 4, bezier = "quickOut" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 4, bezier = "quickOut" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "quickOut", style = "slide" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 4, bezier = "quickOut", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 4, bezier = "quickOut", style = "slide" })
hl.animation({ leaf = "zoomFactor", enabled = false, speed = 0, bezier = "default" })
