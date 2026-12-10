---------------
---- INPUT ----
---------------

-- https://wiki.hypr.land/configuring/core/config-options/

hl.config({
	input = {
		kb_layout = "es",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
		},
	},

	cursor = {
		hide_on_key_press = true,
	},

	ecosystem = {
		-- Required for hl.permission() rules (files/permissions.lua) to be enforced.
		-- Needs a Hyprland restart, not applied on reload.
		enforce_permissions = true,
	},

	input_capture = {
		capture_modifiers = true,
		enforce_barriers = false,
	},
})
