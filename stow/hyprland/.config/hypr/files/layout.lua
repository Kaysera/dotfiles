-- Master layout config. Only workspaces 1 and 2 use master (see
-- files/workspaces.lua): helium and zed are centered as a 16:9 zone over the
-- Samsung's width (mfact 0.5 -> 2048 of 4096 logical px), with secondary
-- windows falling on the two side "half screens" (orientation center makes
-- slaves alternate left/right). Everything else stays on dwindle.
hl.config({
	master = {
		new_status = "slave", -- new windows on 1/2 stay secondary; the main app keeps the center
		mfact = 0.5, -- center zone = 50% of the width, sides 25% each
		orientation = "center",
		slave_count_for_center_master = 0, -- center the master even when alone
		always_keep_position = true, -- keep it centered with no slaves
	},
})
