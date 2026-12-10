-------------------
---- AUTOSTART ----
-------------------

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- See https://wiki.hypr.land/configuring/core/autostart/

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
	-- Monitor control for the Philips (DDC) and PipeWire audio management.
	hl.exec_cmd("beacn-utility")
	hl.exec_cmd("pipeweaver-daemon")
	hl.exec_cmd("~/.local/bin/handle-monitors.sh")
	hl.exec_cmd("~/dotfiles/scripts/switcher.sh")
	hl.exec_cmd("wl-clip-persist --clipboard regular")
end)
