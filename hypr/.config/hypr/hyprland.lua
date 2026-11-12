local browser = "firefox"
local terminal = "wezterm"
local mail = "thunderbird"
local todo = "superproductivity"
local fileManager = "~/.config/shell_scripts/elio-float.sh"
local bluetoothManager = "blueman-manager"
local passwordManager = "Bitwarden"
local menu = "~/.config/shell_scripts/open-menu.sh"
local spotify = "spotify"

local altMod = "ALT"
local winMod = "SUPER"

local internal = "eDP-1"

hl.env("XCURSOR_SIZE", "18")
hl.env("HYPRCURSOR_SIZE", "18")

hl.monitor({ output = internal, mode = "preferred", position = "auto", scale = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.5 })

local function disable_internal()
    if hl.get_monitor(internal) ~= nil then
        hl.monitor({ output = internal, disabled = true })
    end
end

local function is_external(monitor)
    return monitor.name ~= internal and monitor.name ~= "FALLBACK" and not monitor.name:match("^HEADLESS")
end

local function reload_when_undocked()
    if hl.get_monitor(internal) ~= nil then
        return
    end
    for _, monitor in ipairs(hl.get_monitors()) do
        if is_external(monitor) then
            return
        end
    end
    hl.exec_cmd("hyprctl reload")
end

local function enable_internal()
    if hl.get_monitor(internal) ~= nil then
        return
    end
    hl.timer(reload_when_undocked, { timeout = 200, type = "oneshot" })
end

local function disable_if_external()
    for _, monitor in ipairs(hl.get_monitors()) do
        if is_external(monitor) then
            disable_internal()
            return
        end
    end
end

local function enable_if_alone()
    for _, monitor in ipairs(hl.get_monitors()) do
        if is_external(monitor) then
            return
        end
    end
    enable_internal()
end

hl.on("hyprland.start", disable_if_external)
hl.on("config.reloaded", disable_if_external)
hl.on("monitor.added", function(monitor)
    if monitor ~= nil and is_external(monitor) then
        disable_internal()
    end
end)
hl.on("monitor.removed", function(monitor)
    if monitor ~= nil and monitor.name == internal then
        return
    end
    enable_if_alone()
end)

hl.config({
    general = {
        gaps_in = 0,
        gaps_out = 0,
        border_size = 0,
        col = {
            active_border = "rgba(d79921ff)",
            inactive_border = "rgba(3c383688)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },
    decoration = {
        rounding = 0,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = false,
        },
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
            ignore_opacity = false,
            new_optimizations = true,
            noise = 0,
            contrast = 1.0,
            brightness = 1.0,
            vibrancy = 0.0,
        },
    },
    animations = {
        enabled = false,
    },
    dwindle = {
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
    xwayland = {
        force_zero_scaling = true,
    },
    ecosystem = {
        no_donation_nag = true,
        no_update_news = true,
    },
    misc = {
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        focus_on_activate = true,
        enable_anr_dialog = false,
        allow_session_lock_restore = true,
        render_unfocused_fps = 5,
    },
    input = {
        kb_layout = "us,us",
        kb_variant = "dvorak,",
        kb_options = "caps:swapescape,grp:win_space_toggle",
        follow_mouse = 1,
        repeat_delay = 330,
        repeat_rate = 35,
        touchpad = {
            natural_scroll = false,
            scroll_factor = 0.20,
        },
    },
})

hl.device({
    name = "samodostal-one_mcu_dactyl_5x6",
    kb_layout = "us",
    kb_variant = "",
    kb_options = "grp:win_space_toggle",
    resolve_binds_by_sym = true,
})

hl.device({
    name = "samodostal-3x3_sencha",
    kb_layout = "us",
    kb_variant = "",
    kb_options = "grp:win_space_toggle",
    resolve_binds_by_sym = true,
})

hl.device({
    name = "corne-keyboard",
    kb_layout = "us",
    kb_variant = "",
    kb_options = "grp:win_space_toggle",
    resolve_binds_by_sym = true,
})

hl.device({
    name = "zmk-project-corne-keyboard",
    kb_layout = "us",
    kb_variant = "",
    kb_options = "grp:win_space_toggle",
    resolve_binds_by_sym = true,
})

hl.device({
    name = "dualsense-wireless-controller-touchpad",
    enabled = false,
})

hl.bind(altMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(altMod .. " + P", hl.dsp.workspace.move({ monitor = "+1" }))
hl.bind(altMod .. " + O", hl.dsp.window.swap({ next = true }))
hl.bind(altMod .. " + G", hl.dsp.exec_cmd("~/.config/shell_scripts/confirm-kill-window.sh"))
hl.bind(altMod .. " + N", hl.dsp.exec_cmd("~/.config/shell_scripts/toggle-notes.sh"))

hl.bind(winMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(winMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(altMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(altMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(altMod .. " + T", hl.dsp.exec_cmd(terminal))

hl.bind(altMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
    hl.bind("L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })
    hl.bind("H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
    hl.bind("K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
    hl.bind("J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })
    hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind(altMod .. " + A", hl.dsp.window.float({ action = "toggle" }))
hl.bind(altMod .. " + C", hl.dsp.window.center())

hl.bind(winMod .. " + L", hl.dsp.focus({ direction = "left" }))
hl.bind(winMod .. " + H", hl.dsp.focus({ direction = "right" }))
hl.bind(winMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(winMod .. " + J", hl.dsp.focus({ direction = "down" }))

local workspace_keys = {
    { "H", 1 },
    { "M", 2 },
    { "W", 3 },
    { "V", 4 },
    { "Z", 5 },
    { "semicolon", 6 },
    { "Q", 7 },
    { "J", 8 },
    { "K", 9 },
    { "U", 10 },
}

for _, workspace in ipairs(workspace_keys) do
    hl.bind(altMod .. " + " .. workspace[1], hl.dsp.focus({ workspace = workspace[2] }))
    hl.bind(altMod .. " + SHIFT + " .. workspace[1], hl.dsp.window.move({ workspace = workspace[2], follow = true }))
end

hl.bind(altMod .. " + " .. winMod .. " + P", hl.dsp.exec_cmd("hyprpicker --autocopy"))
hl.bind(altMod .. " + " .. winMod .. " + S", hl.dsp.exec_cmd("grimshot savecopy area"))
hl.bind("XF86Display", hl.dsp.exec_cmd("~/.config/shell_scripts/wallpaper-cycle.sh next"))
hl.bind("SHIFT + XF86Display", hl.dsp.exec_cmd("~/.config/shell_scripts/wallpaper-cycle.sh back"))

hl.bind("Insert", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
hl.bind("SHIFT + Insert", hl.dsp.exec_cmd("~/.config/shell_scripts/professional-mode.sh toggle"))

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/shell_scripts/brightness-key.sh down"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("~/.dotfiles/scripts/.config/shell_scripts/brightness-key.sh up"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86HangupPhone", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86PickupPhone", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86NotificationCenter", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
local shaderPath = (os.getenv("HOME") or "") .. "/.config/hypr/shaders/vibrant.glsl"

local function toggle_shader()
    if hl.get_config("decoration:screen_shader") == "" then
        hl.config({ decoration = { screen_shader = shaderPath } })
    else
        hl.config({ decoration = { screen_shader = "" } })
    end
end

hl.bind("XF86Favorites", toggle_shader, { locked = true })

hl.window_rule({
    name = "spotify_workspace",
    match = { class = "^(Spotify)$" },
    workspace = "9",
})

hl.window_rule({
    name = "float_managers",
    match = { class = "^(elio|elio-file|thunar|" .. bluetoothManager .. "|" .. passwordManager .. ")$" },
    float = true,
    size = "1200 800",
})

hl.window_rule({
    name = "notes_scratch",
    match = { class = "^notes-scratch$" },
    float = true,
    size = "900 686",
    center = true,
})

hl.window_rule({
    name = "thunar_style",
    match = { class = "^(thunar)$" },
    opacity = "0.98 0.94",
})

hl.window_rule({
    name = "godot_run",
    match = { class = "^(gerry_dae)$" },
    float = true,
})

hl.window_rule({
    name = "pip_float",
    match = { title = "^Picture-in-Picture$" },
    float = true,
    pin = true,
    move = { "(monitor_w*1)-window_w-20", "0" },
    size = { "monitor_w*0.25", "monitor_h*0.25" },
})

hl.window_rule({
    name = "float_border",
    match = { float = true },
    border_size = 1,
    border_color = "rgb(3c3836)",
    center = true,
})

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hyprsunset --identity")
    hl.exec_cmd("~/.dotfiles/scripts/.config/shell_scripts/brightness.py daemon")
    hl.exec_cmd("~/.config/shell_scripts/wallpaper-cycle.sh daemon")
    hl.exec_cmd("waybar")
    hl.exec_cmd("dunst")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("ydotoold")
    hl.exec_cmd("solaar --window=hide")
    hl.exec_cmd("~/.config/shell_scripts/mx-master-workspace.py")

    hl.exec_cmd(browser, { workspace = "1 silent", monitor = "HDMI-A-1" })
    hl.exec_cmd(terminal, { workspace = "2 silent", monitor = "HDMI-A-1" })
    hl.exec_cmd(mail, { workspace = "7 silent", monitor = "HDMI-A-1" })
    hl.exec_cmd(todo, { workspace = "8 silent", monitor = "HDMI-A-1" })
    hl.exec_cmd(spotify)
end)
