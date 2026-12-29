-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable only the preinstalled app/webapp bindings, set this in the same
-- place in ~/.config/hypr/hyprland.lua:
--   omarchy_preinstalled_bindings = false

-- Add a new binding. xdg-terminal-exec opens the default terminal.
-- o.bind("SUPER + SHIFT + R", "SSH", "xdg-terminal-exec -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

o.rebind("SUPER + N", "File manager", { launch = "dolphin" })
o.rebind("SUPER + G", "Google Chrome", "google-chrome-stable")
o.rebind("SUPER + Y", "Google Chrome", "google-chrome-stable")
o.rebind("SUPER + D", "Omarchy menu", { menu = "omarchy" })

o.rebind("SUPER + H", "Focus left", hl.dsp.focus({ direction = "left" }))
o.rebind("SUPER + J", "Focus down", hl.dsp.focus({ direction = "down" }))
o.rebind("SUPER + K", "Focus up", hl.dsp.focus({ direction = "up" }))
o.rebind("SUPER + L", "Focus right", hl.dsp.focus({ direction = "right" }))

o.rebind("SUPER + SHIFT + H", "Move window left", hl.dsp.window.swap({ direction = "l" }))
o.rebind("SUPER + SHIFT + J", "Move window down", hl.dsp.window.swap({ direction = "d" }))
o.rebind("SUPER + SHIFT + K", "Move window up", hl.dsp.window.swap({ direction = "u" }))
o.rebind("SUPER + SHIFT + L", "Move window right", hl.dsp.window.swap({ direction = "r" }))

o.rebind("SUPER + ALT + H", "Resize window left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
o.rebind("SUPER + ALT + L", "Resize window right", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
o.rebind("SUPER + ALT + K", "Resize window up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
o.rebind("SUPER + ALT + J", "Resize window down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))


o.rebind("SUPER + SHIFT + ALT + H", "Move window to left monitor", hl.dsp.window.move({ monitor = "left" }))
o.rebind("SUPER + SHIFT + ALT + J", "Move window to lower monitor", hl.dsp.window.move({ monitor = "bottom" }))
o.rebind("SUPER + SHIFT + ALT + K", "Move window to upper monitor", hl.dsp.window.move({ monitor = "top" }))
o.rebind("SUPER + SHIFT + ALT + L", "Move window to right monitor", hl.dsp.window.move({ monitor = "right" }))

-- o.rebind("SUPER + SHIFT + ALT + H", "Move workspace to left monitor", hl.dsp.workspace.move({ monitor = "left" }))
-- o.rebind("SUPER + SHIFT + ALT + J", "Move workspace to lower monitor", hl.dsp.workspace.move({ monitor = "bottom" }))
-- o.rebind("SUPER + SHIFT + ALT + K", "Move workspace to upper monitor", hl.dsp.workspace.move({ monitor = "top" }))
-- o.rebind("SUPER + SHIFT + ALT + L", "Move workspace to right monitor", hl.dsp.workspace.move({ monitor = "right" }))

o.rebind("SUPER + i", "Fullscreen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
o.bind("SUPER + U", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
o.rebind("SUPER + R", "Toggle window split", hl.dsp.layout("togglesplit"))
o.rebind("SUPER + O", "Former workspace", hl.dsp.focus({ workspace = "previous" }))

-- o.rebind("SUPER + CTRL + L", "Next workspace", hl.dsp.focus({ workspace = "e+1" }))
-- o.rebind("SUPER + CTRL + H", "Previous workspace", hl.dsp.focus({ workspace = "e-1" }))

-- o.rebind("SUPER + CTRL + L", "Next workspace", hl.dsp.focus({ workspace = "r+1" }))
-- o.rebind("SUPER + CTRL + H", "Previous workspace", hl.dsp.focus({ workspace = "r-1" }))

o.rebind("SUPER + CTRL + J", "Next monitor", hl.dsp.focus({ monitor = "eDP-1" }))
o.rebind("SUPER + CTRL + K", "Next monitor", hl.dsp.focus({ monitor = "HDMI-A-1" }))

o.rebind("SUPER + C", "Open commands menu", "wlogout")
