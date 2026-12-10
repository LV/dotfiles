-- Rex configuration
-- Leader: Ctrl+Space, mirroring the tmux prefix.
--
-- Sequences are one-shot: Ctrl+Space is consumed, then the next key runs the
-- binding. Turn on Settings > Terminal > Keyboard > Show Key Sequence Hints
-- to see which keys can follow the leader.

-- --------------------------------------------------------------------- tabs
-- tmux windows map to Rex tabs.

rex.bind("ctrl+space>c", "client.tab.new")
rex.bind("ctrl+space>n", "client.tab.next")
rex.bind("ctrl+space>p", "client.tab.previous")
rex.bind("ctrl+space>,", "client.tab.rename")
rex.bind("ctrl+space>shift+7", "client.tab.close") -- &

for i = 1, 9 do
  rex.bind("ctrl+space>" .. i, "client.tab.goto", { index = i })
end

-- -------------------------------------------------------------------- panes

rex.bind("ctrl+space>shift+5", "pane.split", { direction = "right" }) -- %
rex.bind("ctrl+space>shift+'", "pane.split", { direction = "down" })  -- "

rex.bind("ctrl+space>h", "pane.focus.left")
rex.bind("ctrl+space>j", "pane.focus.down")
rex.bind("ctrl+space>k", "pane.focus.up")
rex.bind("ctrl+space>l", "pane.focus.right")
rex.bind("ctrl+space>left", "pane.focus.left")
rex.bind("ctrl+space>down", "pane.focus.down")
rex.bind("ctrl+space>up", "pane.focus.up")
rex.bind("ctrl+space>right", "pane.focus.right")

rex.bind("ctrl+space>o", "pane.focus_next")
rex.bind("ctrl+space>z", "pane.zoom")
rex.bind("ctrl+space>x", "pane.close")
rex.bind("ctrl+space>=", "pane.balance")
rex.bind("ctrl+space>[", "pane.copy_mode.enter")

-- ----------------------------------------------------------------- sessions

rex.bind("ctrl+space>s", "session.switch")
rex.bind("ctrl+space>shift+4", "session.rename") -- $

-- --------------------------------------------------------------------- misc

rex.bind("ctrl+space>shift+;", "client.palette.toggle") -- :
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })

-- ------------------------------------------------------------- resize mode
-- Exclusive mode, so unbound keys don't type into the terminal while
-- resizing. Shift repeats with a larger step. Escape or Enter leaves it.

rex.mode("resize", { exclusive = true })
rex.bind("ctrl+space>r", "client.mode.enter", { name = "resize" })

rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })

rex.bind("resize/shift+h", "pane.resize", { direction = "left", amount = 15 })
rex.bind("resize/shift+j", "pane.resize", { direction = "down", amount = 15 })
rex.bind("resize/shift+k", "pane.resize", { direction = "up", amount = 15 })
rex.bind("resize/shift+l", "pane.resize", { direction = "right", amount = 15 })

rex.bind("resize/=", "pane.balance")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("resize/enter", "client.mode.exit")
