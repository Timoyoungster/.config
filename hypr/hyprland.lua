-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
  output   = "",
  mode     = "preferred",
  position = "auto",
  scale    = "auto",
})
-- hl.monitor({ output = "DP-1",     mode = "3840x2160@120", position = "auto-center-up", scale = 2 })
-- hl.monitor({ output = "DP-2",     mode = "3840x2160@120", position = "auto-center-up", scale = 2 })
hl.monitor({ output = "eDP-1",    mode = "2560x1600@180", position = "auto", scale = 1.6 })
hl.monitor({ output = "HDMI-A-1", mode = "3840x2160@240", position = "auto-center-up", scale = 2 })

function disable_builtin_monitor()
  hl.monitor({ output = "eDP-1", disabled = true})
end

hl.config({
  xwayland = {
    force_zero_scaling = true,
  }
})

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal_init = "ghostty"
local terminal      = "ghostty +new-window"
local bareterm      = "ghostty -e /bin/env zsh +new-window"
local browser       = "glide-bin"
local menu          = "tofi-drun"


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function () 
  hl.exec_cmd("mako")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("batsignal -b -n BAT0")
  hl.exec_cmd(terminal_init, { workspace = "4 silent" })
  hl.exec_cmd(browser, { workspace = "1 silent" })
  hl.exec_cmd("1password", { workspace = 5 })
  -- hl.exec_cmd("pcloudcc -u timo.proemer04@gmail.com -d -m ~/pcloud")
end)

hl.on("hyprland.shutdown", function ()
  -- hl.exec_cmd("echo finalize | pcloudcc -k")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

-- dark theme
hl.env("QT_QPA_PLATFORMTHEME","hyprqt6engine")
hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme \"prefer-dark\"")
hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme \"adw-gtk3\"")

hl.env("HYPRCURSOR_THEME","Future-Cyan-Hyprcursor_Theme")
hl.env("HYPRCURSOR_SIZE","40")
hl.env("XCURSOR_SIZE","24")
hl.env("GDK_SCALE", "2")

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

hl.config({
  ecosystem = {
    enforce_permissions = true,
  },
})

hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/hyprshot", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
  general = {
    gaps_in  = 5,
    gaps_out = 20,

    border_size = 2,

    col = {
      active_border   = { colors = {"rgba(7c6ef8ee)", "rgba(5b82f5ee)"}, angle = 45 },
      inactive_border = "rgba(595959aa)",
    },

    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
    resize_on_border = false,

    -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
    allow_tearing = false,

    layout = "dwindle",
  },

  decoration = {
    rounding       = 10,
    rounding_power = 2,

    -- Change transparency of focused and unfocused windows
    active_opacity   = 1.0,
    inactive_opacity = 1.0,

    shadow = {
      enabled      = true,
      range        = 4,
      render_power = 3,
      color        = 0xee1a1a1a,
    },

    blur = {
      enabled   = false,
      size      = 3,
      passes    = 1,
      vibrancy  = 0.1696,
    },
  },

  animations = {
    enabled = true,
  },
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 256, dampening = 25 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1,    bezier = "default", style = "slide" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })
hl.animation({ leaf = "monitorAdded",  enabled = true,  speed = 7,    bezier = "quick" })

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
  dwindle = {
    preserve_split = true, -- You probably want this
  },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
  master = {
    new_status = "master",
  },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
  scrolling = {
    fullscreen_on_one_column = true,
  },
})

----------------
----  MISC  ----
----------------

hl.config({
  misc = {
    force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
    disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
  }
})

hl.config({
  cursor = {
    inactive_timeout = 5,
  }
})

---------------
---- INPUT ----
---------------

hl.config({
  input = {
    kb_layout  = "us",
    kb_variant = "dvorak",
    kb_model   = "",
    kb_options = "",
    kb_rules   = "",

    accel_profile = "flat",

    follow_mouse = 2,

    sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

    touchpad = {
      natural_scroll = false,
    }
  }
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
  name                 = "cradio-keyboard",
  kb_variant           = "",
  resolve_binds_by_sym = 1,
})

hl.device({
  name                 = "zmk-project-cradio-keyboard",
  kb_variant           = "",
  resolve_binds_by_sym = 1,
})


hl.config({
  gestures = {
    workspace_swipe_distance = 200,
    workspace_swipe_cancel_ratio = 0.1,
    workspace_swipe_touch = true,
  }
})

hl.config({
  binds = {
    hide_special_on_workspace_change = true,
  }
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(bareterm, { floating = true }))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + S", hl.dsp.layout("togglesplit"))    -- dwindle only
hl.bind(mainMod .. " + Z", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pin())

hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.exec_cmd("1password --quick-access"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + N",         hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.window.cycle_next({ next = false }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 6 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
  hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + 0",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))

hl.define_submap("resize", function()

  hl.bind("l", hl.dsp.window.resize({ x =  10, y =   0, relative = true }), { repeating = true })
  hl.bind("h", hl.dsp.window.resize({ x = -10, y =   0, relative = true }), { repeating = true })
  hl.bind("k", hl.dsp.window.resize({ x =   0, y = -10, relative = true }), { repeating = true })
  hl.bind("j", hl.dsp.window.resize({ x =   0, y =  10, relative = true }), { repeating = true })

  hl.bind("catchall", hl.dsp.submap("reset"))

end)

-- Move workflows to monitors
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.submap("move_workflow"))
hl.define_submap("move_workflow", 'reset', function()

  hl.bind("l", hl.dsp.workspace.move({ monitor = "r" }))
  hl.bind("h", hl.dsp.workspace.move({ monitor = "l" }))
  hl.bind("k", hl.dsp.workspace.move({ monitor = "u" }))
  hl.bind("j", hl.dsp.workspace.move({ monitor = "d" }))

  hl.bind("catchall", hl.dsp.submap("reset"))

end)

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

hl.bind("XF86Launch3", hl.dsp.exec_cmd("pkill -x wvkbd-custom || wvkbd-custom -L 300"), { locked = true })

hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("makoctl dismiss"), { locked = true, repeating = true})
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("makoctl dismiss --all"), { locked = true, repeating = true})
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("makoctl invoke & makoctl dismiss"), { locked = true, repeating = true})

-- screenshot
hl.bind(mainMod .. " + ALT + S", hl.dsp.exec_cmd("hyprshot -m active -m window -- imv"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m active -m window --clipboard-only"))
hl.bind(mainMod .. " + SHIFT + ALT + S", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))

hl.bind(mainMod .. " + ALT + B", disable_builtin_monitor)
-- hl.bind(mainMod .. " + SHIFT + ALT + B", configure_builtin_monitor)

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
  -- Ignore maximize requests from all apps. You'll probably like this.
  name  = "suppress-maximize-events",
  match = { class = ".*" },

  suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
  -- Fix some dragging issues with XWayland
  name  = "fix-xwayland-drags",
  match = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },

  no_focus = true,
})

hl.workspace_rule({ workspace = "1", default_name = "browser" }) -- , monitor = "eDP-1" })
hl.workspace_rule({ workspace = "2", default_name = "social" }) -- , monitor = "eDP-1" })
hl.workspace_rule({ workspace = "3", default_name = "utils" }) -- , monitor = "eDP-1" })
hl.workspace_rule({ workspace = "4", default_name = "code" }) -- , monitor = "eDP-1" })
hl.workspace_rule({ workspace = "5", default_name = "1password" }) -- , monitor = "eDP-1" })
hl.workspace_rule({ workspace = "6", default_name = "external" }) -- , monitor = "DP-2" })

-- hl.on("monitor.added", function(mon)
--   hl.notification.create({ 
--     text = "Monitor added: " .. mon.name,
--     duration = 5000
--   })
--   monitors = hl.get_monitors()
--   if #monitors > 1 then
--     hl.monitor({ output = 'eDP-1', disabled = true })
--   end
-- end)
--
-- hl.on("monitor.removed", function(mon)
--   hl.notification.create({ 
--     text = "Monitor removed: " .. mon.name, 
--     duration = 5000 
--   })
--   monitors = hl.get_monitors()
--   if #monitors == 0 then
--     configure_builtin_monitor()
--   end
-- end)

-- vim:ts=2 sw=2 et:
