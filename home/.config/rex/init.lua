local create_float_action = function(name, title, cmd)
  rex.action {
    title = title,
    name = name,
    run = function(ctx, args)
      rex.session.new_layer {
        session_id = ctx.session_id,
        bounds = { x = 0.05, y = 0.05, w = 0.9, h = 0.9 },
        focus = true,
        layout = rex.layout.block {
          flavor = "com.superlogical.terminal.shell",
          options = {
            command = cmd,
          },
        },
      }
    end,
  }
end

create_float_action("scratch", "Open a scratch shell")
create_float_action("lazygit", "Open layzgit", { "lazygit" })
create_float_action("rex_api_list", "Open rex api list", {
  "sh",
  "-c",
  [[
  rex api list |
    fzf \
      --reverse \
      --accept-nth 1 \
      --preview 'rex api describe {1}' \
      --preview-window bottom \
      --preview-border sharp
  ]],
})
create_float_action("rex_client_actions", "Open rex client actions", {
  "sh",
  "-c",
  "rex -C tomato actions | fzf --reverse",
})

-- =============================================================================

rex.bind("alt+g", "lazygit")

rex.bind("alt+r", "scratch")

rex.bind("ctrl+;>,", "client.tab.rename")
rex.bind("alt+t", "client.tab.new")
rex.bind("alt+n", "client.tab.next")
rex.bind("alt+shift+n", "client.tab.previous")

rex.bind("alt+w", "pane.split", { direction = "down" })
rex.bind("alt+e", "pane.split", { direction = "right" })
rex.bind("alt+f", "pane.zoom")

rex.bind("alt+h", "pane.focus", { direction = "left" })
rex.bind("alt+j", "pane.focus", { direction = "down" })
rex.bind("alt+k", "pane.focus", { direction = "up" })
rex.bind("alt+l", "pane.focus", { direction = "right" })

rex.bind("alt+pageup", "pane.scroll", { lines = -20 })
rex.bind("alt+pagedown", "pane.scroll", { lines = 20 })

rex.bind("ctrl+;>space", "pane.actions")
rex.bind("ctrl+;>f", "client.search")
rex.bind("ctrl+;>[", "pane.copy_mode")

rex.bind("alt+p", "client.palette.toggle")
rex.bind("alt+.", "client.config.reload")
rex.bind("alt+,", "client.settings")
rex.bind("alt+b", "client.sidebar.toggle")

rex.bind("alt+=", "client.font.increase")
rex.bind("alt+-", "client.font.decrease")
rex.bind("alt+0", "client.font.reset")

rex.bind("ctrl+;>shift+4", "session.rename")
rex.bind("alt+o", "session.switch")

rex.bind("alt+q", "client.close")

rex.bind("ctrl+;>h>c", "rex_client_actions")
rex.bind("ctrl+;>h>a", "rex_api_list")
