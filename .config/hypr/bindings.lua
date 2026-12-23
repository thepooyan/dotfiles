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

o.rebind("SUPER + H", "Focus left", hl.dsp.focus({ direction = "left" }))
o.rebind("SUPER + J", "Focus down", hl.dsp.focus({ direction = "down" }))
o.rebind("SUPER + K", "Focus up", hl.dsp.focus({ direction = "up" }))
o.rebind("SUPER + L", "Focus right", hl.dsp.focus({ direction = "right" }))

o.rebind("SUPER + N", "File manager", { launch = "dolphin" })
o.rebind("SUPER + G", "Google Chrome", "google-chrome-stable")
o.rebind("SUPER + D", "Omarchy menu", { menu = "omarchy" })

o.rebind("SUPER + SHIFT + H", "Move window left", hl.dsp.window.swap({ direction = "l" }))
o.rebind("SUPER + SHIFT + J", "Move window down", hl.dsp.window.swap({ direction = "d" }))
o.rebind("SUPER + SHIFT + K", "Move window up", hl.dsp.window.swap({ direction = "u" }))
o.rebind("SUPER + SHIFT + L", "Move window right", hl.dsp.window.swap({ direction = "r" }))

o.rebind("SUPER + ALT + H", "Resize window left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
o.rebind("SUPER + ALT + L", "Resize window right", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
o.rebind("SUPER + ALT + K", "Resize window up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
o.rebind("SUPER + ALT + J", "Resize window down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))

o.rebind("SUPER + i", "Fullscreen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
