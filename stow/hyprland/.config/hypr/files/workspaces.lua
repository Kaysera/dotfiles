------------------------------
---- WINDOWS AND WORKSPACES ----
------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/window-rules/
-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/

-- Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Workspaces 1-3: browser, editor, terminal. Pinned to DP-2 (the Samsung,
-- main screen) so config reloads and monitor mode switches don't reassign
-- them to the Philips. On 1 and 2 the main app (helium, zed) uses the master
-- layout centered as a 16:9 zone; secondary windows fall on the side halves.
hl.workspace_rule({ workspace = "1", persistent = true, monitor = "desc:Samsung", layout = "master", layout_opts = { orientation = "center" } })
hl.workspace_rule({ workspace = "2", persistent = true, monitor = "desc:Samsung", layout = "master", layout_opts = { orientation = "center" } })
hl.workspace_rule({ workspace = "3", persistent = true, monitor = "desc:Samsung" })

hl.window_rule({ match = { tag = "browser" }, workspace = "1" })
hl.window_rule({ match = { tag = "codeeditor" }, workspace = "2" })
hl.window_rule({ match = { tag = "terminal" }, workspace = "3" })

-- Apps land on their workspaces via the tag rules above (see files/tags.lua).
hl.on("hyprland.start", function()
	hl.exec_cmd("helium-browser")
	hl.exec_cmd("zeditor")
	hl.exec_cmd("ghostty")
end)
