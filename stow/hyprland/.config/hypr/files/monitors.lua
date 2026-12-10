------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
-- Outputs are selected by description (make/model/serial), not by port, so they
-- survive connector changes. Samsung is declared first: Hyprland makes the
-- first configured monitor the primary one.

-- Samsung CRG9 49" (DP): bottom screen, PRINCIPAL. Its state changes via the
-- monitor's OSD (PBP half vs full panel) and cannot live in this static file:
-- every config reload re-applies these rules and would clobber the runtime
-- state. ~/.local/bin/handle-monitors.sh owns the real state (see its state
-- file) and re-applies it at startup and on every config.reloaded event below.
-- Baseline below = full mode (5120x1440@120, scale 1.25 -> 4096 logical px).
hl.monitor({
	output = "desc:Samsung Electric Company C49RG9x",
	mode = "5120x1440@119.97",
	position = "0x1080", -- below the Philips (1920x1080)
	scale = "1.25",
})

-- Philips 27" (HDMI): top screen, centered over the Samsung's logical width.
-- Full mode: (4096 - 1920) / 2 = 1088. Half mode (handle-monitors.sh) aligns
-- it with its physical projection instead (x = 952).
hl.monitor({
	output = "desc:Philips Consumer Electronics Company PHL27E1N1100A UHB2620021431",
	mode = "1920x1080@120", -- max refresh rate
	position = "1088x0",
	scale = "1",
})

-- Reloads re-apply the static rules above; restore the saved runtime state
-- (full/half, scales and offsets) right after.
hl.on("config.reloaded", function()
	hl.exec_cmd("~/.local/bin/handle-monitors.sh saved")
end)
