-- ColorBlock Theme (Modernist Clean Blocks)
dofile(os.getenv("HOME") .. "/.config/hypr/common.lua")

hl.config({
    general = {
        gaps_in       = 6,
        gaps_out      = 12,
        border_size   = 2,
        layout        = "dwindle",
        allow_tearing = false,
        col = {
            active_border   = { colors = { "rgba(e5a93cff)", "rgba(8e7ca8ff)" }, angle = 45 },
            inactive_border = "rgba(8e7ca833)",
        },
    },
    decoration = {
        rounding         = 12,
        active_opacity   = 0.98,
        inactive_opacity = 0.90,
        shadow = {
            enabled      = true,
            range        = 16,
            render_power = 2,
            color        = "rgba(1e202228)",
        },
        blur = {
            enabled           = true,
            size              = 8,
            passes            = 2,
            new_optimizations = true,
        },
    },
    misc = {
        background_color = 0xfff0ebe3,
    },
})

apply_juicy_animations()
