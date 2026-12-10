-- Video Calls workspace
hl.workspace_rule({ workspace = "6", persistent = true })

hl.window_rule({ match = { tag = "videocall" }, opacity = "1.0 1.0" })
hl.window_rule({ match = { tag = "videocall" }, workspace = "6" })

-- hl.window_rule({ match = { class = "^(Bitwarden)$" }, no_screen_share = true })
