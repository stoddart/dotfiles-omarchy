-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Screenshot for Lofree (no working Print key)
o.bind("SUPER + F2", "Screenshot", "omarchy-capture-screenshot")

-- Nightlight toggle (SUPER + CTRL + N is now Network in Omarchy defaults)
o.bind("SUPER + ALT + N", "Toggle nightlight", "omarchy-toggle-nightlight")

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
	o.bind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
	o.bind_hold(
		"F9",
		"Start dictation (push-to-talk)",
		"omarchy-dictation start",
		"Stop dictation (push-to-talk)",
		"omarchy-dictation stop"
	)
end

-- Reel: begin. Written by install.sh; delete this block to remove the binds.
-- Key names follow the active keyboard layout.
o.bind("SUPER + R", "Reel start/stop", "reel toggle")
o.bind("SUPER + SHIFT + R", "Reel panel", { panel = "io.github.tahadx.reel" })
o.bind("SUPER + ALT + O", "Reel pause/resume", "reel toggle-pause")

-- Zoom controls (Apple-style: non-conflicting Ctrl+Alt, mouse wheel, & touchpad gestures)
o.bind("CTRL + ALT + equal", "Reel zoom in", "reel zoom-in")
o.bind("CTRL + ALT + minus", "Reel zoom out", "reel zoom-out")
o.bind("CTRL + ALT + 0", "Reel zoom reset", "reel zoom-reset")
o.bind("CTRL + ALT + 8", "Reel zoom toggle", "reel zoom-toggle")
o.bind("CTRL + ALT + mouse_up", "Reel zoom in", "reel zoom-in --step 0.15")
o.bind("CTRL + ALT + mouse_down", "Reel zoom out", "reel zoom-out --step 0.15")

-- Keycodes for zoom shortcuts (works across any active keyboard layout)
o.bind("CTRL + ALT + code:21", "Reel zoom in", "reel zoom-in")
o.bind("CTRL + ALT + code:20", "Reel zoom out", "reel zoom-out")
o.bind("CTRL + ALT + code:19", "Reel zoom reset", "reel zoom-reset")
o.bind("CTRL + ALT + code:17", "Reel zoom toggle", "reel zoom-toggle")

-- Pan the zoomed view; hold to keep moving, Shift to cover more ground
-- o.bind_hold("CTRL + ALT + code:113", "Reel pan left", "reel zoom-pan left --hold", "Reel pan left release", "reel zoom-pan --stop")
-- o.bind_hold("CTRL + ALT + code:114", "Reel pan right", "reel zoom-pan right --hold", "Reel pan right release", "reel zoom-pan --stop")
-- o.bind_hold("CTRL + ALT + code:111", "Reel pan up", "reel zoom-pan up --hold", "Reel pan up release", "reel zoom-pan --stop")
-- o.bind_hold("CTRL + ALT + code:116", "Reel pan down", "reel zoom-pan down --hold", "Reel pan down release", "reel zoom-pan --stop")
o.bind_hold(
	"CTRL + ALT + SHIFT + code:113",
	"Reel pan left fast",
	"reel zoom-pan left --hold --fast",
	"Reel pan left fast release",
	"reel zoom-pan --stop"
)
o.bind_hold(
	"CTRL + ALT + SHIFT + code:114",
	"Reel pan right fast",
	"reel zoom-pan right --hold --fast",
	"Reel pan right fast release",
	"reel zoom-pan --stop"
)
o.bind_hold(
	"CTRL + ALT + SHIFT + code:111",
	"Reel pan up fast",
	"reel zoom-pan up --hold --fast",
	"Reel pan up fast release",
	"reel zoom-pan --stop"
)
o.bind_hold(
	"CTRL + ALT + SHIFT + code:116",
	"Reel pan down fast",
	"reel zoom-pan down --hold --fast",
	"Reel pan down fast release",
	"reel zoom-pan --stop"
)
-- Reel: end.
