{ config, pkgs, lib, hostConfig, ... }:

{
  xdg.configFile."umbriel/config.toml".text = ''
    [general]
    show_cheatsheet = false

    [environment]
    QT_QPA_PLATFORMTHEME = "qt6ct"
    ELECTRON_OZONE_PLATFORM_HINT = "auto"
    TERMINAL = "ghostty"

    [screenshot]
    path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png"

    [output.${hostConfig.monitor}]
    mode = "${hostConfig.mode}"
    scale = 1.0

    [appearance]
    prefer_no_csd = true
    border_width = 3
    outer_border_width = 0
    corner_radius = 12

    [appearance.shadow]
    enabled = true
    softness = 30
    offset_x = 0
    offset_y = 5

    [appearance.blur]
    enabled = true
    optimized = true
    passes = 2
    radius = 3
    noise = 0.02
    brightness = 0.9
    contrast = 0.9
    saturation = 1.1

    [animation]
    enabled = true
    curve = "spring:1,1600"

    [animation.overview]
    workspace_curve = "spring:1,1600"

    [input.cursor]
    theme = "Bibata-Modern-Classic"
    size = 24

    [input.keyboard]
    layout = "us,ru"
    options = "grp:caps_toggle"
    numlock_toggle = true

    [input.mouse]
    accel_profile = "flat"
    sensitivity = -0.5
    scroll_factor = 1.0

    [input.touchpad]
    tap = true
    disable_while_typing = true
    disable_on_external_mouse = true
    drag_lock = "sticky"
    natural_scroll = true

    [layout]
    mode = "scrolling"
    gap = 32
    extent_presets = [0.333, 0.5, 0.667]

    [layout.scrolling]
    default_extent_fraction = 0.5
    center_underfull_strip = true
    center_focused = "never"

    [overview]
    background_blur = false
    workspace_wallpaper = false

    [colors.overview]
    background_tint = "#00000000"
    workspace_background = "#00000000"
    shadow = "#00000000"

    [hot_corners.top_left]
    enabled = false

    [[window_rule]]
    default_maximize = true

    [[window_rule]]
    match.app_id = '^org\.gnome\.'
    default_floating = true
    default_floating_size_px = { width = 480, height = 860 }
    default_maximize = false

    [[window_rule]]
    match.app_id = '^org\.gnome\.(Showtime|SystemMonitor)$'
    default_floating = true
    default_floating_size_px = { width = 860, height = 540 }
    default_maximize = false

    [[window_rule]]
    match.app_id = '^org\.gtk\.'
    default_floating = true
    default_floating_size_px = { width = 480, height = 860 }
    default_maximize = false

    [[window_rule]]
    match.app_id = 'Steam'
    match.title = '^steam$'
    default_maximize = true

    [[window_rule]]
    match.app_id = 'Steam'
    match.title = '^(Friends List|.*Chats?)$'
    default_floating = true
    default_floating_size_px = { width = 800, height = 600 }
    default_maximize = false

    [[layer_rule]]
    match.namespace = '^noctalia-(bar-[^"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^"]*)$'
    blur = true
    blur_ignore_alpha = 0.4
    blur_popups = true

    [[layer_rule]]
    match.namespace = '^noctalia-(notification|dock|panel|attached-panel|osd)$'
    blur_optimized = false

    [keybinds]
    "Mod+Tab" = { action = "overview-toggle", repeat = false }
    "Mod+Shift+B" = { action = "cheatsheet-toggle", repeat = false }
    "Mod+Return" = { action = "spawn ghostty", repeat = false }
    "Mod+R" = { action = "spawn noctalia msg panel-toggle launcher", repeat = false }
    "Mod+Shift+R" = { action = "window-cycle-primary-extent", repeat = false }
    "Mod+V" = { action = "spawn noctalia msg panel-toggle clipboard", repeat = false }
    "Mod+N" = { action = "spawn noctalia msg panel-toggle notifications", repeat = false }
    "Mod+Alt+L" = { action = "spawn noctalia msg session lock", repeat = false }
    "Mod+Shift+E" = { action = "session-quit skip-confirmation", repeat = false }

    "Ctrl+WheelUp" = { action = "spawn noctalia msg volume-up 10", allow_when_locked = true }
    "Ctrl+WheelDown" = { action = "spawn noctalia msg volume-down 10", allow_when_locked = true }
    "XF86AudioRaiseVolume" = { action = "spawn noctalia msg volume-up 10", allow_when_locked = true }
    "XF86AudioLowerVolume" = { action = "spawn noctalia msg volume-down 10", allow_when_locked = true }
    "XF86AudioMute" = { action = "spawn noctalia msg volume-mute", allow_when_locked = true, repeat = false }
    "XF86AudioMicMute" = { action = "spawn noctalia msg mic-mute", allow_when_locked = true, repeat = false }
    "XF86MonBrightnessUp" = { action = "spawn noctalia msg brightness-up", allow_when_locked = true }
    "XF86MonBrightnessDown" = { action = "spawn noctalia msg brightness-down", allow_when_locked = true }

    "Mod+Shift+C" = { action = "window-close", repeat = false }
    "Mod+F" = { action = "window-toggle-maximize", repeat = false }
    "Mod+Shift+F" = { action = "window-toggle-fullscreen", repeat = false }
    "Mod+Shift+Space" = { action = "window-toggle-floating", repeat = false }
    "Mod+Shift+V" = { action = "window-focus-switch-floating", repeat = false }

    "Mod+Left" = "window-focus-left"
    "Mod+Down" = "window-focus-down"
    "Mod+Up" = "window-focus-up"
    "Mod+Right" = "window-focus-right"
    "Mod+H" = "window-focus-left"
    "Mod+J" = "window-focus-down"
    "Mod+K" = "window-focus-up"
    "Mod+L" = "window-focus-right"

    "Mod+Shift+J" = "window-consume-or-expel-left"
    "Mod+Shift+Left" = "column-move-left"
    "Mod+Shift+Up" = "window-move-up"
    "Mod+Shift+Right" = "column-move-right"
    "Mod+Shift+H" = "column-move-left"
    "Mod+Shift+K" = "window-move-up"
    "Mod+Shift+L" = "column-move-right"

    "Mod+Home" = "column-focus-first"
    "Mod+End" = "column-focus-last"
    "Mod+Ctrl+Home" = "column-move-to-first"
    "Mod+Ctrl+End" = "column-move-to-last"

    "Mod+Ctrl+Left" = "output-focus-left"
    "Mod+Ctrl+Right" = "output-focus-right"
    "Mod+Ctrl+H" = "output-focus-left"
    "Mod+Ctrl+J" = "output-focus-down"
    "Mod+Ctrl+K" = "output-focus-up"
    "Mod+Ctrl+L" = "output-focus-right"

    "Mod+Shift+Ctrl+Left" = "column-move-to-output-left"
    "Mod+Shift+Ctrl+Down" = "column-move-to-output-down"
    "Mod+Shift+Ctrl+Up" = "column-move-to-output-up"
    "Mod+Shift+Ctrl+Right" = "column-move-to-output-right"
    "Mod+Shift+Ctrl+H" = "column-move-to-output-left"
    "Mod+Shift+Ctrl+J" = "column-move-to-output-down"
    "Mod+Shift+Ctrl+K" = "column-move-to-output-up"
    "Mod+Shift+Ctrl+L" = "column-move-to-output-right"

    "Mod+Page_Down" = "workspace-next"
    "Mod+Page_Up" = "workspace-previous"
    "Mod+U" = "workspace-next"
    "Mod+I" = "workspace-previous"
    "Mod+Ctrl+Down" = "column-move-to-workspace-next"
    "Mod+Ctrl+Up" = "column-move-to-workspace-previous"
    "Mod+Ctrl+U" = "column-move-to-workspace-next"
    "Mod+Ctrl+I" = "column-move-to-workspace-previous"

    "Mod+Shift+Page_Down" = "workspace-move-down"
    "Mod+Shift+Page_Up" = "workspace-move-up"
    "Mod+Shift+U" = "workspace-move-down"
    "Mod+Shift+I" = "workspace-move-up"

    "Mod+WheelDown" = { action = "workspace-next", cooldown_ms = 150 }
    "Mod+WheelUp" = { action = "workspace-previous", cooldown_ms = 150 }
    "Mod+Ctrl+WheelDown" = { action = "column-move-to-workspace-next", cooldown_ms = 150 }
    "Mod+Ctrl+WheelUp" = { action = "column-move-to-workspace-previous", cooldown_ms = 150 }
    "Mod+WheelRight" = "window-focus-right"
    "Mod+WheelLeft" = "window-focus-left"
    "Mod+Ctrl+WheelRight" = "column-move-right"
    "Mod+Ctrl+WheelLeft" = "column-move-left"
    "Mod+Shift+WheelDown" = "window-focus-right"
    "Mod+Shift+WheelUp" = "window-focus-left"
    "Mod+Ctrl+Shift+WheelDown" = "column-move-right"
    "Mod+Ctrl+Shift+WheelUp" = "column-move-left"

    "Mod+1" = "workspace-switch --index 1"
    "Mod+2" = "workspace-switch --index 2"
    "Mod+3" = "workspace-switch --index 3"
    "Mod+4" = "workspace-switch --index 4"
    "Mod+5" = "workspace-switch --index 5"
    "Mod+6" = "workspace-switch --index 6"
    "Mod+7" = "workspace-switch --index 7"
    "Mod+8" = "workspace-switch --index 8"
    "Mod+9" = "workspace-switch --index 9"

    "Mod+Shift+1" = "window-move-to-workspace --index 1"
    "Mod+Shift+2" = "window-move-to-workspace --index 2"
    "Mod+Shift+3" = "window-move-to-workspace --index 3"
    "Mod+Shift+4" = "window-move-to-workspace --index 4"
    "Mod+Shift+5" = "window-move-to-workspace --index 5"
    "Mod+Shift+6" = "window-move-to-workspace --index 6"
    "Mod+Shift+7" = "window-move-to-workspace --index 7"
    "Mod+Shift+8" = "window-move-to-workspace --index 8"
    "Mod+Shift+9" = "window-move-to-workspace --index 9"

    "Mod+W" = { action = "spawn firefox", repeat = false }
    "Mod+E" = { action = "spawn nautilus", repeat = false }
    "Pause" = { action = "spawn playerctl play-pause", repeat = false }
    "Shift+MouseBack" = { action = "spawn noctalia msg mic-mute", repeat = false }
    "Mod+O" = { action = "spawn noctalia msg mic-mute", allow_when_locked = true, repeat = false }

    "Mod+Ctrl+R" = "window-set-secondary-extent 1.0"
    "Mod+Ctrl+F" = "window-set-primary-extent 1.0"
    "Mod+C" = "column-center"
    "Mod+Ctrl+C" = "column-center"

    "Mod+Minus" = "window-modify-primary-extent -0.02"
    "Mod+Equal" = "window-modify-primary-extent +0.02"
    "Mod+Shift+Minus" = "window-modify-secondary-extent -0.02"
    "Mod+Shift+Equal" = "window-modify-secondary-extent +0.02"

    "Mod+Shift+S" = { action = "spawn noctalia msg screenshot-region --annotate", repeat = false }
    "Mod+Shift+W" = { action = "spawn noctalia msg screenshot-window --annotate", repeat = false }
    "Mod+Shift+A" = { action = "spawn noctalia msg screenshot-fullscreen --annotate", repeat = false }

    "Mod+Escape" = { action = "shortcuts-inhibit-toggle", allow_when_inhibited = true, repeat = false }
    "Mod+Shift+P" = { action = "dpms-off", repeat = false }

    "Mod+Shift+D" = { action = "spawn equibop", repeat = false }
    "Mod+Shift+Q" = { action = "spawn fluxer-bin", repeat = false }

    [include]
    files = []

    [include.optional]
    files = ["noctalia.toml"]
  '';
}
