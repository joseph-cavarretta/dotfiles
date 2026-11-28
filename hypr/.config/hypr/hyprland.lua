----------------
---- MONITORS ----
----------------

-- Fallback for any unlisted output
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "1" })

-- Primary monitor: left, normal
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "0x0", scale = "1", transform = 0 })

-- Secondary monitor: right
hl.monitor({ output = "DP-3", mode = "1920x1080@60", position = "1920x0", scale = "1", transform = 0 })

-------------------------
---- LOOK AND FEEL ----
-------------------------

hl.config({
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        accel_profile = "flat",
        sensitivity = 0.0,
    },

    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        layout = "dwindle",
        allow_tearing = false,
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },
        active_opacity = 1.0,
        inactive_opacity = 1.0,
    },

    animations = {
        enabled = false,
    },
})

----------------------
---- WINDOW RULES ----
----------------------

-- Obsidian has no window transparency of its own on Linux (its
-- translucency setting is macOS-only), so match kitty's 0.85 here
hl.window_rule({
    name = "obsidian-opacity",
    match = { class = "^(md\\.obsidian\\.Obsidian)$" },
    opacity = "0.85 0.85",
})

-- Ignore apps asking to maximize themselves; otherwise a maximized window
-- covers the workspace and new windows stack on it instead of tiling
hl.window_rule({
    name = "suppress-maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Arch-only: Zed matches Obsidian/kitty's 0.85 opacity
local function is_arch()
    local f = io.open("/etc/os-release", "r")
    if not f then
        return false
    end
    local contents = f:read("a")
    f:close()
    return contents:match("\nID=arch\n") ~= nil or contents:match("^ID=arch\n") ~= nil
end

if is_arch() then
    hl.window_rule({
        name = "zed-opacity",
        match = { class = "^(dev\\.zed\\.Zed)$" },
        opacity = "0.85 0.85",
    })
end

------------------
---- KEYBINDS ----
------------------

local mod = "SUPER"
local screenshot = 'grim -g "$(slurp)" - | tee "$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png" | wl-copy'

-- Apps
hl.bind(mod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind(mod .. " + G", hl.dsp.exec_cmd("google-chrome-stable"))
hl.bind(mod .. " + O", hl.dsp.exec_cmd("obsidian"))
hl.bind(mod .. " + C", hl.dsp.exec_cmd("google-chrome-stable --new-window --app=https://chatgpt.com"))
hl.bind(mod .. " + Y", hl.dsp.exec_cmd("google-chrome-stable --new-window --app=https://youtube.com"))
hl.bind(mod .. " + I", hl.dsp.exec_cmd("google-chrome-stable --new-window --app=https://gemini.google.com"))
hl.bind(mod .. " + Z", hl.dsp.exec_cmd("~/.config/hypr/scripts/zed-cwd.sh"))
hl.bind(mod .. " + F", hl.dsp.exec_cmd("thunar"))

-- Window control
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + T", hl.dsp.window.float({ action = "toggle" }))

-- Lock screen; windows keep running behind it. pidof avoids stacking two locks
hl.bind(mod .. " + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))

-- Exit Hyprland
hl.bind(mod .. " + X", hl.dsp.exit())

-- MacOS-style window switching
hl.bind(mod .. " + Tab", hl.dsp.window.cycle_next())
hl.bind(mod .. " + SHIFT + Tab", hl.dsp.window.cycle_next({ direction = "prev" }))

-- Focus and move windows with the arrow keys
for _, dir in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mod .. " + " .. dir, hl.dsp.focus({ direction = dir }))
    hl.bind(mod .. " + SHIFT + " .. dir, hl.dsp.window.move({ direction = dir }))
end

-- Workspaces 1 - 5
for i = 1, 5 do
    hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Keyboard volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

-- Restart the wallpaper: scripts/mpvpaper-loop.sh relaunches it on all monitors
hl.bind(mod .. " + W", hl.dsp.exec_cmd("pkill -x mpvpaper"))

-- Snip: drag-select area, save + copy to clipboard (Mac Cmd+Shift+4 style)
hl.bind("Print", hl.dsp.exec_cmd(screenshot))
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd(screenshot))

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("~/.config/hypr/scripts/mpvpaper-loop.sh")
    hl.exec_cmd("systemctl --user start hyprpolkitagent mako")
end)
