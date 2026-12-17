-- NeoBrutalism Theme (Bold Black Borders & Hard 8px Offset Shadows)
dofile(os.getenv("HOME") .. "/.config/hypr/common.lua")

hl.config({
    general = {
        gaps_in       = 8,
        gaps_out      = 16,
        border_size   = 4,
        layout        = "dwindle",
        allow_tearing = false,
        col = {
            active_border   = { colors = { "rgb(000000)", "rgb(ff006e)", "rgb(000000)", "rgb(ffe600)" }, angle = 45 },
            inactive_border = "rgb(000000)",
        },
    },
    decoration = {
        rounding         = 8,
        active_opacity   = 1.0,
        inactive_opacity = 0.98,
        shadow = {
            enabled      = true,
            range        = 0,
            offset       = { 8, 8 },
            color        = "rgb(000000)",
            render_power = 4,
        },
        blur = {
            enabled = false,
        },
    },
    misc = {
        background_color = 0xfffffdf0,
    },
})

apply_juicy_animations()
