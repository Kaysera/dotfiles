rex.bind("cmd+enter", "pane.split.auto")
rex.bind("ctrl+enter", "pane.split.auto")

for byte = string.byte("a"), string.byte("z") do
  local letter = string.char(byte)
  rex.bind("cmd+" .. letter, "pane.send_key", { key = "ctrl+" .. letter })
end
rex.bind("cmd+shift+c", "pane.copy")
rex.bind("cmd+shift+v", "pane.paste")
