-- RetroBoy Theme (GameBoy DMG 4-Shade Aesthetic)
dofile(os.getenv("HOME") .. "/.config/hypr/common.lua")

hl.config({
    general = {
        gaps_in       = 6,
        gaps_out      = 12,
        border_size   = 4,
        layout        = "dwindle",
        allow_tearing = false,
        col = {
            active_border   = { colors = { "rgb(8bac0f)", "rgb(306230)", "rgb(8bac0f)", "rgb(0f380f)" }, angle = 45 },
            inactive_border = "rgb(0f380f)",
        },
    },
    decoration = {
        rounding         = 0,
        active_opacity   = 1.0,
        inactive_opacity = 0.98,
        shadow = {
            enabled      = true,
            range        = 0,
            offset       = { 6, 6 },
            color        = "rgb(0f380f)",
            render_power = 4,
        },
        blur = {
            enabled = false,
        },
    },
    animations = {
        enabled = true,
    },
    misc = {
        background_color = 0xff0f380f,
    },
})

hl.curve("snap",   { type = "bezier", points = { {0.0, 0.0}, {0.2, 1.0} } })
hl.curve("pop",    { type = "bezier", points = { {0.1, 1.2}, {0.1, 1.0} } })
hl.curve("linear", { type = "bezier", points = { {0.0, 0.0}, {1.0, 1.0} } })

hl.animation({ leaf = "windows",          enabled = true, speed = 3,  bezier = "pop",    style = "popin 80%" })
hl.animation({ leaf = "windowsIn",        enabled = true, speed = 3,  bezier = "pop",    style = "popin 80%" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 2,  bezier = "snap",   style = "popin 80%" })
hl.animation({ leaf = "windowsMove",      enabled = true, speed = 3,  bezier = "snap" })
hl.animation({ leaf = "border",           enabled = true, speed = 2,  bezier = "default" })
hl.animation({ leaf = "borderangle",      enabled = true, speed = 30, bezier = "linear", style = "loop" })
hl.animation({ leaf = "layers",           enabled = true, speed = 2,  bezier = "pop",    style = "popin 80%" })
hl.animation({ leaf = "layersIn",         enabled = true, speed = 2,  bezier = "pop",    style = "popin 80%" })
hl.animation({ leaf = "layersOut",        enabled = true, speed = 2,  bezier = "snap",   style = "popin 80%" })
hl.animation({ leaf = "fade",             enabled = true, speed = 2,  bezier = "snap" })
hl.animation({ leaf = "fadeIn",           enabled = true, speed = 2,  bezier = "snap" })
hl.animation({ leaf = "fadeOut",          enabled = true, speed = 2,  bezier = "snap" })
hl.animation({ leaf = "fadeSwitch",       enabled = true, speed = 2,  bezier = "snap" })
hl.animation({ leaf = "fadeDim",          enabled = true, speed = 2,  bezier = "snap" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 3,  bezier = "snap",   style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3,  bezier = "pop",    style = "slidevert" })
