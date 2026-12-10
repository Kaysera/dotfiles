-- Move all workspaces to second monitor
for i = 1, 10 do
	hl.bind("CTRL + ALT + SUPER + M", hl.dsp.workspace.move({ workspace = i, monitor = "0" }))
end

-- Move all workspaces to laptop monitor
for i = 1, 10 do
	hl.bind("CTRL + ALT + SUPER + SHIFT + M", hl.dsp.workspace.move({ workspace = i, monitor = "1" }))
end
