-- Charcoal Theme (Monochromatic Architectural Minimalism)
dofile(os.getenv("HOME") .. "/.config/hypr/common.lua")

hl.env("QT_QPA_PLATFORMTHEME", "kde")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

hl.config({
    general = {
        gaps_in       = 2,
        gaps_out      = 4,
        border_size   = 1,
        layout        = "dwindle",
        allow_tearing = false,
        col = {
            active_border   = { colors = { "rgb(ffb000)", "rgb(ff5500)" }, angle = 45 },
            inactive_border = "rgb(262626)",
        },
    },
    decoration = {
        rounding         = 0,
        active_opacity   = 1.0,
        inactive_opacity = 0.85,
        shadow = {
            enabled = true,
            range   = 0,
            color   = "rgba(ffb00022)",
        },
        blur = {
            enabled           = true,
            size              = 2,
            passes            = 1,
            new_optimizations = true,
            xray              = true,
        },
    },
    misc = {
        background_color = 0xff000000,
    },
})

apply_juicy_animations()
