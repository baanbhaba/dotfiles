-- Sketchbook Theme (Crisp Paper, Graphite & Physical Spring Physics)
dofile(os.getenv("HOME") .. "/.config/hypr/common.lua")

hl.config({
    general = {
        gaps_in       = 5,
        gaps_out      = 10,
        border_size   = 2,
        layout        = "dwindle",
        allow_tearing = false,
        col = {
            active_border   = { colors = { "rgb(18181b)", "rgb(71717a)" }, angle = 45 },
            inactive_border = "rgb(e4e4e7)",
        },
    },
    decoration = {
        rounding         = 12,
        active_opacity   = 1.0,
        inactive_opacity = 0.94,
        shadow = {
            enabled      = true,
            range        = 18,
            render_power = 2,
            color        = "rgba(18181b16)",
        },
        blur = {
            enabled           = true,
            size              = 4,
            passes            = 2,
            new_optimizations = true,
        },
    },
    animations = {
        enabled = true,
    },
    misc = {
        background_color = 0xfff8f9fa,
    },
})

hl.curve("bounce",      { type = "bezier", points = { {0.175, 0.885}, {0.32, 1.275} } })
hl.curve("spring",      { type = "bezier", points = { {0.340, 1.350}, {0.64, 1.000} } })
hl.curve("slideBounce", { type = "bezier", points = { {0.050, 0.900}, {0.10, 1.100} } })
hl.curve("linear",      { type = "bezier", points = { {0.000, 0.000}, {1.00, 1.000} } })

hl.animation({ leaf = "windows",          enabled = true,  speed = 5, bezier = "bounce",      style = "popin 60%" })
hl.animation({ leaf = "windowsIn",        enabled = true,  speed = 5, bezier = "bounce",      style = "popin 60%" })
hl.animation({ leaf = "windowsOut",       enabled = true,  speed = 4, bezier = "spring",      style = "popin 70%" })
hl.animation({ leaf = "windowsMove",      enabled = true,  speed = 5, bezier = "bounce" })
hl.animation({ leaf = "fade",             enabled = false })
hl.animation({ leaf = "fadeIn",           enabled = false })
hl.animation({ leaf = "fadeOut",          enabled = false })
hl.animation({ leaf = "fadeSwitch",       enabled = false })
hl.animation({ leaf = "fadeShadow",       enabled = false })
hl.animation({ leaf = "fadeDim",          enabled = false })
hl.animation({ leaf = "border",           enabled = true,  speed = 4, bezier = "spring" })
hl.animation({ leaf = "borderangle",      enabled = true,  speed = 25, bezier = "linear",     style = "loop" })
hl.animation({ leaf = "workspaces",       enabled = true,  speed = 6, bezier = "slideBounce", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true,  speed = 5, bezier = "bounce",      style = "slidevert" })
hl.animation({ leaf = "layers",           enabled = true,  speed = 5, bezier = "bounce",      style = "popin 65%" })
hl.animation({ leaf = "layersIn",         enabled = true,  speed = 5, bezier = "bounce",      style = "popin 65%" })
hl.animation({ leaf = "layersOut",        enabled = true,  speed = 4, bezier = "spring",      style = "popin 70%" })
