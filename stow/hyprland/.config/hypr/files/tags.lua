-- See https://wiki.hypr.land/configuring/core/rules/window-rules/#tags

-- Tag floating apps
hl.window_rule({
	match = { class = "(blueman-manager|float\\.Impala|float\\.Wiremix|org\\.gnome\\.NautilusPreviewer|Bitwarden)" },
	tag = "+floating-window",
})
hl.window_rule({
	match = {
		class = "(xdg-desktop-portal-gtk|DesktopEditors|org\\.gnome\\.Nautilus)",
		title = "^(Open.*Files?|Open [F|f]older.*|Save.*Files?|Save.*As|Save|All Files)",
	},
	tag = "+floating-window",
})

-- Tag Videocall apps
hl.window_rule({ match = { class = ".*meet\\.google\\.com.*" }, tag = "+videocall" }) -- Google Meet
hl.window_rule({
	match = { initial_class = "slack", initial_title = ".*junta.*" }, -- Slack Huddles (Junta in Spanish)
	tag = "+videocall",
})
hl.window_rule({ match = { class = ".*eklohemcaidmdodheamaonenkegafdne.*" }, tag = "+videocall" }) -- Google Meet PWA

-- Tag Code Editors
hl.window_rule({ match = { class = "(codium|code|.*zed.*)" }, tag = "+codeeditor" }) -- VSCodium, VSCode and Zed editor

-- Tag Terminal Emulators
hl.window_rule({ match = { class = ".*tty.*" }, tag = "+terminal" })

-- Tag Internet Browsers
hl.window_rule({ match = { class = "(.*zen|chromium-browser|.*helium)" }, tag = "+browser" })
hl.window_rule({ match = { initial_title = "(.*Chromium.*)" }, tag = "+browser" })

-- Tag LLMs
hl.window_rule({ match = { class = "(chrome-claude\\.ai.*)" }, tag = "+llm" })

-- Tag Notion app
hl.window_rule({ match = { class = "(chrome-notion\\.so.*)" }, tag = "+notion" })
hl.window_rule({ match = { class = "(chrome-www\\.notion\\.so.*)" }, tag = "+notion" })

-- Tag Mail app
hl.window_rule({ match = { class = "(chrome-mail\\.notion\\.so.*)" }, tag = "+mail" })

-- Tag Calendar app
hl.window_rule({ match = { class = "(chrome-calendar\\.notion\\.so.*)" }, tag = "+calendar" })
