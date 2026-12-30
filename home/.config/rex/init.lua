local create_float_action = function(name, title, cmd)
  local perc = 0.95
  rex.action {
    title = title,
    name = name,
    run = function(ctx, args)
      local cwd =
        rex.block.call("com.superlogical.terminal", "process", {}).child.cwd
      rex.session.new_layer {
        session_id = ctx.session_id,
        bounds = { x = (1 - perc) / 2, y = (1 - perc) / 2, w = perc, h = perc },
        focus = true,
        layout = rex.layout.block {
          flavor = "com.superlogical.terminal.shell",
          options = {
            cwd = cwd,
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
  'rex -C "$HOSTNAME" actions | fzf --reverse',
})

-- =============================================================================

rex.bind("ctrl+;>g", "lazygit")
rex.bind("alt+g", "lazygit")

rex.bind("ctrl+;>r", "scratch")
rex.bind("alt+r", "scratch")

rex.bind("ctrl+;>t>r", "client.tab.rename")
rex.bind("ctrl+;>t>n", "client.tab.new")
rex.bind("alt+t", "client.tab.new")
rex.bind("alt+n", "client.tab.next")
rex.bind("alt+shift+n", "client.tab.previous")

rex.bind("ctrl+;>p>s", "pane.split", { direction = "down" })
rex.bind("alt+w", "pane.split", { direction = "down" })
rex.bind("ctrl+;>p>v", "pane.split", { direction = "down" })
rex.bind("alt+e", "pane.split", { direction = "right" })
rex.bind("ctrl+;>p>f", "pane.zoom")
rex.bind("alt+f", "pane.zoom")

rex.bind("alt+h", "pane.focus", { direction = "left" })
rex.bind("alt+j", "pane.focus", { direction = "down" })
rex.bind("alt+k", "pane.focus", { direction = "up" })
rex.bind("alt+l", "pane.focus", { direction = "right" })

rex.bind("alt+pageup", "pane.scroll", { lines = -20 })
rex.bind("alt+pagedown", "pane.scroll", { lines = 20 })

rex.bind("ctrl+;>p>a", "pane.actions")
rex.bind("ctrl+;>f", "client.search")
rex.bind("ctrl+;>[", "pane.copy_mode")

rex.bind("alt+p", "client.palette.toggle")
rex.bind("ctrl+;>c>r", "client.config.reload")
rex.bind("alt+.", "client.config.reload")
rex.bind("ctrl+;>c>o", "client.settings")
rex.bind("alt+,", "client.settings")

rex.bind("ctrl+;>c>+", "client.font.increase")
rex.bind("alt+=", "client.font.increase")
rex.bind("ctrl+;>c>-", "client.font.decrease")
rex.bind("alt+-", "client.font.decrease")
rex.bind("ctrl+;>c>0", "client.font.reset")
rex.bind("alt+0", "client.font.reset")

rex.bind("ctrl+;>s>r", "session.rename")
rex.bind("ctrl+;>s>o", "session.switch")
rex.bind("alt+o", "session.switch")

rex.bind("ctrl+;>q", "client.close")
rex.bind("alt+q", "client.close")

rex.bind("ctrl+;>h>c", "rex_client_actions")
rex.bind("ctrl+;>h>a", "rex_api_list")
