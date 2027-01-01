-- ~/.config/hypr/hyprland.lua

-- 1. Load pywal colors (with your current palette as safe fallback)
local ok, wal = pcall(dofile, os.getenv("HOME") .. "/.cache/wal/colors-hyprland.lua")
if not ok then
  wal = {
    background = "rgb(010215)",
    foreground = "rgb(7ba4be)",
    color0     = "rgb(010215)",
    color1     = "rgb(5D085D)",
    color2     = "rgb(024C74)",
    color3     = "rgb(9D0B60)",
    color4     = "rgb(D61F4C)",
    color5     = "rgb(0B1A90)",
    color6     = "rgb(5632A0)",
    color7     = "rgb(7BA4BE)",
    color8     = "rgb(567285)",
    color9     = "rgb(5D085D)",
    color10    = "rgb(024C74)",
    color11    = "rgb(9D0B60)",
    color12    = "rgb(D61F4C)",
    color13    = "rgb(0B1A90)",
    color14    = "rgb(5632A0)",
    color15    = "rgb(7BA4BE)",
  }
end

-- 2. Monitors
hl.monitor({
  output   = "eDP-1",
  mode     = "preferred",
  position = "auto",
  scale    = "auto",
})

-- 3. Environment variables
hl.env("XCURSOR_SIZE", "24")

-- 4. Autostart (exec-once)
hl.on("hyprland.start", function()
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("bash ~/.config/hypr/scripts/start.sh")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("dunst")
  hl.exec_cmd("nm-applet --indicator")
  hl.exec_cmd("bash ~/.config/hypr/scripts/gaming.sh")
end)

-- 5. Core settings
hl.config({
  input = {
    repeat_rate  = 35,
    repeat_delay = 200,
    kb_layout    = "us",
    kb_variant   = "",
    kb_model     = "",
    kb_options   = "",
    kb_rules     = "",
    follow_mouse = 1,
    sensitivity  = 0,
    touchpad = {
      natural_scroll = false,
    },
  },

  general = {
    gaps_in       = 2,
    gaps_out      = 4,
    border_size   = 1,
    layout        = "master",
    allow_tearing = false,
    col = {
      active_border   = { colors = { wal.color4 }, angle = 45 },
      inactive_border = wal.background,
    },
  },

  decoration = {
    rounding         = 10,
    inactive_opacity = 0.5,
    blur = {
      enabled  = true,
      size     = 2,
      passes   = 2,
      vibrancy = 0.1696,
    },
    shadow = {
      enabled      = true,
      range        = 6,
      render_power = 3,
      color        = wal.color5,
    },
  },

  animations = {
    enabled = true,
  },

  master = {
    new_status = "master",
  },

  misc = {
    force_default_wallpaper = 0,
  },
})

-- 6. Curves & Animations (Hyprland 0.57 table syntax)
hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.animation({ leaf = "windows",     enabled = true, speed = 0.79, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 0.49, bezier = "default", style = "popin 100%" })
hl.animation({ leaf = "border",      enabled = true, speed = 0.39, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 0.8,  bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 0.8,  bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 0.34, bezier = "default" })

-- 7. Per-device config
hl.device({
  name        = "epic-mouse-v1",
  sensitivity = -0.5,
})

-- 8. Keybinds
local mod = "SUPER"

hl.bind(mod .. " + Q",         hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + W",         hl.dsp.exec_cmd("~/.config/hypr/scripts/waybar.sh"))
hl.bind(mod .. " + I",         hl.dsp.exec_cmd("floorp"))
hl.bind(mod .. " + C",         hl.dsp.window.close())
hl.bind(mod .. " + M",         hl.dsp.exit())
hl.bind(mod .. " + E",         hl.dsp.exec_cmd("pkill waybar"))
hl.bind(mod .. " + V",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + F", hl.dsp.exec_cmd("wf-recorder -r --framerate 60 -c h264_vaapi -P7 -d /dev/dri/renderD128 -C ac3_fixed --audio -f /home/ryan/Videos/Screen_capture/audio/$(date +%Y-%m-%d_%H-%m-%s).mp4"))
hl.bind(mod .. " + F",         hl.dsp.exec_cmd("wf-recorder -r --framerate 60 -c h264_vaapi -P7 -d /dev/dri/renderD128 -f /home/ryan/Videos/Screen_capture/no_audio/$(date +%Y-%m-%d_%H-%m-%s).mp4"))
hl.bind(mod .. " + K",         hl.dsp.exec_cmd("pkill wf-recorder"))
hl.bind(mod .. " + SHIFT + P", hl.dsp.exec_cmd('grim -g "$(slurp)" ~/Pictures/Screenshots/$(date +%Y-%m-%d-%H%M%S).png'))
hl.bind(mod .. " + P",         hl.dsp.exec_cmd("~/.config/hypr/scripts/rofi/power_menu.sh"))
hl.bind(mod .. " + J",         hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + R",         hl.dsp.exec_cmd("rofi -show drun -show-icons"))
hl.bind(mod .. " + G",         hl.dsp.exec_cmd("~/.config/hypr/scripts/rofi/search.sh"))
hl.bind(mod .. " + U",         hl.dsp.window.fullscreen())
hl.bind(mod .. " + L",         hl.dsp.exec_cmd("hyprlock"))

-- Focus movement
hl.bind(mod .. " + Left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + Up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + Down",  hl.dsp.focus({ direction = "down" }))

-- Workspaces 1-10
for i = 1, 10 do
  local key = (i == 10) and "0" or tostring(i)
  hl.bind(mod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
  hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Mouse move/resize
-- Mouse move/resize
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- Laptop multimedia & brightness keys
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { flags = "el" })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { flags = "el" })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { flags = "el" })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { flags = "el" })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 1%+"),                   { flags = "el" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 1%-"),                   { flags = "el" })

-- Media playback keys
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { flags = "l" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { flags = "l" })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { flags = "l" })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { flags = "l" })

-- 9. Window rules
hl.window_rule({
  name      = "floorp-ws2",
  match     = { class = "floorp" },
  workspace = 2,
})

hl.window_rule({
  name      = "finamp-ws3",
  match     = { class = "finamp" },
  workspace = 3,
})
