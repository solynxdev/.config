-- Apps that ask to be maximized should stay tiled.
hl.window_rule({
    name = "suppress-maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- XWayland surfaces without a class are usually drag ghosts.
hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

hl.window_rule({
    name = "float-portal-picker",
    match = { class = "^xdg-desktop-portal-gtk$" },
    float = true,
    center = true,
})

hl.window_rule({
    name = "float-pavucontrol",
    match = { class = "^(pavucontrol|org.pulseaudio.pavucontrol)$" },
    float = true,
    size = "820 560",
    center = true,
})

hl.window_rule({
    name = "float-picture-in-picture",
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
    pin = true,
    size = "480 270",
})

hl.window_rule({
    name = "lunara-spotify-glass",
    match = { class = "^(Spotify|spotify)$" },
    opacity = "0.88 0.86 1.0",
})
