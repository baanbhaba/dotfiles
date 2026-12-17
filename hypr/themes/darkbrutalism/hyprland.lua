-- DarkBrutalism Theme (Cyberpunk Matrix Noir & High-Contrast Borders)
dofile(os.getenv("HOME") .. "/.config/hypr/common.lua")

hl.config({
    general = {
        gaps_in       = 8,
        gaps_out      = 16,
        border_size   = 4,
        layout        = "dwindle",
        allow_tearing = false,
        col = {
            active_border   = { colors = { "rgb(FFE600)", "rgb(00F5D4)" }, angle = 45 },
            inactive_border = "rgb(252834)",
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
