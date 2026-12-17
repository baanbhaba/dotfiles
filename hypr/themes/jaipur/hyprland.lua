-- Jaipur Theme (Royal Terracotta & Gold)
dofile(os.getenv("HOME") .. "/.config/hypr/common.lua")

hl.config({
    general = {
        gaps_in       = 4,
        gaps_out      = 8,
        border_size   = 2,
        layout        = "dwindle",
        allow_tearing = false,
        col = {
            active_border   = { colors = { "rgba(c45a3cff)", "rgba(d4a847ff)" }, angle = 45 },
            inactive_border = "rgba(c45a3c40)",
        },
    },
    decoration = {
        rounding         = 6,
        active_opacity   = 0.95,
        inactive_opacity = 0.85,
        shadow = {
            enabled      = true,
            range        = 14,
            render_power = 2,
            color        = "rgba(c45a3c59)",
        },
        blur = {
            enabled           = true,
            size              = 6,
            passes            = 3,
            new_optimizations = true,
        },
    },
    misc = {
        background_color = 0xff250707,
    },
})

apply_juicy_animations()
