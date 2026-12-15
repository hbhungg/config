-- Migrated from ~/.tmux.conf (prefix `)
rex.action{
  name  = "last_tab",
  title = "Last Tab",
  run   = function(ctx, args)
    local view, err = rex.session.view{}
    if view == nil then return end
    if view.active_window_id == nil then return end
    local r, e = rex.call("focus_history.reverse", {
      session_id    = view.session_id,
      not_window_id = view.active_window_id,
    })
    if r == nil or not r.reversed or r.window_id == nil then return end
    for i, w in ipairs(view.windows or {}) do
      if w.window_id == r.window_id then
        rex.client.queue("client.tab.goto", { index = i })
        return
      end
    end
  end,
}
rex.bind("`>`", "last_tab")
rex.bind("`>e", "pane.send_key", { key = "`" })
rex.bind("`>b", "client.tab.goto", { index = -1 })
rex.bind("`>1", "client.tab.goto", { index = 1 })
rex.bind("`>2", "client.tab.goto", { index = 2 })
rex.bind("`>3", "client.tab.goto", { index = 3 })
rex.bind("`>4", "client.tab.goto", { index = 4 })
rex.bind("`>5", "client.tab.goto", { index = 5 })
rex.bind("`>6", "client.tab.goto", { index = 6 })
rex.bind("`>7", "client.tab.goto", { index = 7 })
rex.bind("`>8", "client.tab.goto", { index = 8 })
rex.bind("`>9", "client.tab.goto", { index = 9 })
rex.bind("`>n", "client.tab.next")
rex.bind("`>p", "client.tab.previous")
rex.bind("`>c", "client.tab.new")
rex.bind("`>[", "pane.copy_mode.enter")
rex.bind("`>x", "client.close")
rex.bind("`>=", "pane.split", { direction = "right" })
rex.bind("`>-", "pane.split", { direction = "down" })
rex.bind("`>k", "session.switch")
rex.bind("shift+enter", "pane.send_key", { key = "shift+enter" })

-- Pane navigation (vim-tmux-navigator style), as requested
rex.bind("ctrl+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+l", "pane.focus", { direction = "right" })
