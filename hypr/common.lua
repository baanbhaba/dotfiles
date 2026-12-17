-- =============================================================================
-- HYPRLAND SHARED BASE CONFIGURATION (Hyprland 0.57+ Lua API)
-- Loaded by ~/.config/hypr/themes/<theme>/hyprland.lua
-- =============================================================================

local home = os.getenv("HOME")

-- -----------------------------------------------------------------------------
-- MONITORS
-- -----------------------------------------------------------------------------
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

-- -----------------------------------------------------------------------------
-- ENVIRONMENT VARIABLES
-- -----------------------------------------------------------------------------
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_STYLE_OVERRIDE", "kvantum")
hl.env("GTK_THEME", "Adwaita:dark")
hl.env("GTK_ICON_THEME", "Papirus-Dark")
hl.env("EDITOR", "nvim")
hl.env("VISUAL", "nvim")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- -----------------------------------------------------------------------------
-- PROGRAMS & CONSTANTS
-- -----------------------------------------------------------------------------
local terminal    = "kitty"
local fileManager = home .. "/.local/bin/file-manager"
local editor      = home .. "/.local/bin/instant-editor"
local menu        = "rofi -show drun -theme " .. home .. "/.config/rofi/config.rasi"
local run         = "rofi -show run -theme " .. home .. "/.config/rofi/config.rasi"
local mainMod     = "SUPER"

-- -----------------------------------------------------------------------------
-- AUTOSTART
-- -----------------------------------------------------------------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP DISPLAY QT_QPA_PLATFORMTHEME")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP DISPLAY QT_QPA_PLATFORMTHEME")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("mako")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("swayosd-server")
    hl.exec_cmd(home .. "/.config/hypr/scripts/workspace_osd.sh")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd(home .. "/.config/hypr/scripts/battery_check.sh")
end)

-- -----------------------------------------------------------------------------
-- INPUT & GESTURES
-- -----------------------------------------------------------------------------
hl.device({
    name        = "synps/2-synaptics-touchpad",
    sensitivity = -0.1,
})

hl.config({
    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        sensitivity  = -0.7,

        touchpad = {
            tap_to_click   = true,
            natural_scroll = true,
        },
    },

    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
    },

    debug = {
        vfr = true,
    },

    dwindle = {
        preserve_split = true,
    },
})

-- -----------------------------------------------------------------------------
-- WINDOW RULES
-- -----------------------------------------------------------------------------
hl.window_rule({
    name  = "system_popups",
    match = { class = "^(nm-connection-editor|org.pulseaudio.pavucontrol|blueman-manager|pavucontrol)$" },
    float = true,
    pin   = true,
    size  = "400 500",
    move  = "cursor -200 -250",
})

hl.window_rule({
    name   = "file_manager_float",
    match  = { class = "^(yazi-fm)$" },
    float  = true,
    size   = "1050 680",
    center = true,
})

hl.window_rule({
    name   = "instant_editor_float",
    match  = { class = "^(instant-editor)$" },
    float  = true,
    size   = "1100 720",
    center = true,
})

hl.window_rule({
    name      = "quake_terminal_float",
    match     = { class = "^(quake-terminal)$" },
    workspace = "special:scratchpad",
    float     = true,
    size      = "80% 55%",
    move      = "10% 40",
})

hl.window_rule({
    name   = "cava_float",
    match  = { class = "^(cava-visualizer)$" },
    float  = true,
    size   = "850 280",
    center = true,
})

hl.window_rule({
    name  = "picture_in_picture_pin",
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
    pin   = true,
    size  = "640 360",
    move  = "1260 680",
})

hl.window_rule({
    name   = "mpv_float",
    match  = { class = "^(mpv)$" },
    float  = true,
    center = true,
})

hl.window_rule({
    name       = "steam_games_fullscreen",
    match      = { class = "^(steam_app_.*)$" },
    fullscreen = true,
})

hl.window_rule({
    name   = "space_weather_float",
    match  = { class = "^(space-weather)$" },
    float  = true,
    size   = "890 540",
    center = true,
})

-- -----------------------------------------------------------------------------
-- KEYBINDINGS - APPLICATIONS & ACTIONS
-- -----------------------------------------------------------------------------
hl.bind(mainMod .. " + Q",            hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + W",            hl.dsp.window.close())
hl.bind(mainMod .. " + M",            hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/powermenu.sh"))
hl.bind(mainMod .. " + E",            hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + C",            hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + N",            hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + I",            hl.dsp.exec_cmd(home .. "/.local/bin/rofi-wifi"))
hl.bind(mainMod .. " + B",            hl.dsp.exec_cmd(home .. "/.local/bin/rofi-bluetooth"))
hl.bind(mainMod .. " + SHIFT + B",    hl.dsp.exec_cmd(home .. "/.local/bin/rofi-brightness"))
hl.bind(mainMod .. " + grave",        hl.dsp.exec_cmd(home .. "/.local/bin/toggle-scratchpad"))
hl.bind(mainMod .. " + SHIFT + A",    hl.dsp.exec_cmd(home .. "/.local/bin/toggle-cava"))
hl.bind(mainMod .. " + SHIFT + V",    hl.dsp.exec_cmd(home .. "/.local/bin/clipboard-menu"))
hl.bind(mainMod .. " + V",            hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P",            hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J",            hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + F",            hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + Escape",       hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + R",            hl.dsp.exec_cmd(run))
hl.bind(mainMod .. " + Z",            hl.dsp.window.fullscreen_state({ internal = 0, client = 1 }))
hl.bind(mainMod .. " + X",            hl.dsp.exec_cmd(home .. "/.local/bin/toggle-invert"))

-- -----------------------------------------------------------------------------
-- KEYBINDINGS - WINDOW & WORKSPACE NAVIGATION
-- -----------------------------------------------------------------------------
hl.bind(mainMod .. " + left",         hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right",        hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",           hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",         hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i,          hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i,  hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + mouse:272",    hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",    hl.dsp.window.resize(), { mouse = true })

-- -----------------------------------------------------------------------------
-- HARDWARE CONTROLS
-- -----------------------------------------------------------------------------
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("swayosd-client --output-volume raise"),       { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("swayosd-client --output-volume lower"),       { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true })
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("playerctl play-pause"),                                { locked = true })
hl.bind("XF86AudioPause",        hl.dsp.exec_cmd("playerctl play-pause"),                                { locked = true })
hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("playerctl next"),                                      { locked = true })
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("playerctl previous"),                                  { locked = true })
hl.bind("XF86AudioStop",         hl.dsp.exec_cmd("playerctl stop"),                                      { locked = true })
hl.bind("XF86PowerOff",          hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/powermenu.sh"), { locked = true })
hl.bind("switch:on:Lid Switch", function()
    hl.exec_cmd("loginctl lock-session")
    hl.dispatch(hl.dsp.dpms({ action = "off" }))
end, { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.dpms({ action = "on" }), { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("swayosd-client --brightness raise"),          { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness lower"),          { locked = true, repeating = true })

-- -----------------------------------------------------------------------------
-- SCREENSHOTS
-- -----------------------------------------------------------------------------
hl.bind("Print",                 hl.dsp.exec_cmd(home .. "/.local/bin/screenshot full"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(home .. "/.local/bin/screenshot area"))
hl.bind("ALT + Print",           hl.dsp.exec_cmd(home .. "/.local/bin/screenshot window"))
hl.bind(mainMod .. " + Print",   hl.dsp.exec_cmd(home .. "/.local/bin/screenshot menu"))

-- -----------------------------------------------------------------------------
-- MISC KEYBINDINGS
-- -----------------------------------------------------------------------------
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/wallpaper.sh"))
hl.bind(mainMod .. " + CTRL + W",  hl.dsp.exec_cmd(home .. "/.local/bin/wallpaper-manager"))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(home .. "/.config/hypr/scripts/theme_switcher.sh"))
hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.exec_cmd(home .. "/.local/bin/zen"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd(home .. "/.local/bin/toggle-nightlight"))
hl.bind(mainMod .. " + ALT + K",   hl.dsp.exec_cmd(home .. "/.local/bin/thockd --toggle"))

-- -----------------------------------------------------------------------------
-- SHARED ANIMATION PRESETS
-- -----------------------------------------------------------------------------
function apply_juicy_animations()
    hl.config({ animations = { enabled = true } })

    hl.curve("bounce",    { type = "bezier", points = { {0.18, 0.89}, {0.32, 1.28} } })
    hl.curve("wind",      { type = "bezier", points = { {0.05, 0.90}, {0.10, 1.05} } })
    hl.curve("winIn",     { type = "bezier", points = { {0.10, 1.15}, {0.10, 1.15} } })
    hl.curve("winOut",    { type = "bezier", points = { {0.30, -0.30}, {0.00, 1.00} } })
    hl.curve("md3_decel", { type = "bezier", points = { {0.05, 0.70}, {0.10, 1.00} } })
    hl.curve("linear",    { type = "bezier", points = { {0.00, 0.00}, {1.00, 1.00} } })

    hl.animation({ leaf = "windows",          enabled = true, speed = 4, bezier = "bounce",    style = "popin 70%" })
    hl.animation({ leaf = "windowsIn",        enabled = true, speed = 4, bezier = "winIn",     style = "popin 70%" })
    hl.animation({ leaf = "windowsOut",       enabled = true, speed = 3, bezier = "winOut",    style = "popin 80%" })
    hl.animation({ leaf = "windowsMove",      enabled = true, speed = 4, bezier = "wind",      style = "slide" })
    hl.animation({ leaf = "border",           enabled = true, speed = 2, bezier = "default" })
    hl.animation({ leaf = "borderangle",      enabled = true, speed = 25, bezier = "linear",   style = "loop" })
    hl.animation({ leaf = "layers",           enabled = true, speed = 3, bezier = "bounce",    style = "popin 75%" })
    hl.animation({ leaf = "layersIn",         enabled = true, speed = 3, bezier = "bounce",    style = "popin 75%" })
    hl.animation({ leaf = "layersOut",        enabled = true, speed = 2, bezier = "md3_decel", style = "popin 80%" })
    hl.animation({ leaf = "fade",             enabled = true, speed = 3, bezier = "md3_decel" })
    hl.animation({ leaf = "fadeIn",           enabled = true, speed = 3, bezier = "md3_decel" })
    hl.animation({ leaf = "fadeOut",          enabled = true, speed = 2, bezier = "md3_decel" })
    hl.animation({ leaf = "fadeSwitch",       enabled = true, speed = 3, bezier = "md3_decel" })
    hl.animation({ leaf = "fadeDim",          enabled = true, speed = 3, bezier = "md3_decel" })
    hl.animation({ leaf = "workspaces",       enabled = true, speed = 5, bezier = "wind",      style = "slidefade 20%" })
    hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4, bezier = "bounce",    style = "slidevert" })
end
