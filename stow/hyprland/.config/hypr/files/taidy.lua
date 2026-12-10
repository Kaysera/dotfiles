------------------------------
---- WINDOWS AND WORKSPACES ----
------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/window-rules/
-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/

-- Mail and Calendar workspace
hl.workspace_rule({ workspace = "7", persistent = true, monitor = "DP-2" })
-- Notion (Cohesion) workspace
hl.workspace_rule({ workspace = "8", persistent = true, monitor = "DP-2" })
-- Slack workspace
hl.workspace_rule({ workspace = "9", persistent = true, monitor = "DP-2" })

-- hl.window_rule({ match = { tag = "calendar" }, workspace = "7" })
-- hl.window_rule({ match = { tag = "mail" }, workspace = "7" })
hl.window_rule({ match = { tag = "llm" }, workspace = "7" })
hl.window_rule({ match = { tag = "notion" }, workspace = "8" })
-- hl.window_rule({ match = { class = "Slack" }, workspace = "9" })

-- Apps land on their workspaces via the tag rules above (see files/tags.lua).
hl.on("hyprland.start", function()
	-- hl.exec_cmd('chromium-browser --disable-features=WaylandWpColorManagerV1 --app="https://mail.notion.so"')
	hl.exec_cmd('helium-browser --disable-features=WaylandWpColorManagerV1 --app="https://claude.ai"')
	hl.exec_cmd('helium-browser --disable-features=WaylandWpColorManagerV1 --app="https://notion.so"')
	-- hl.exec_cmd("flatpak run io.github.brunofin.Cohesion")
end)
