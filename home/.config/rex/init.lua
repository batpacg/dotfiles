-- Open lazygit in a floating pane, in the focused pane's directory.
-- The pane closes when lazygit exits.
rex.action({
	name = "lazygit",
	title = "Open lazygit",
	run = function(ctx)
		local cwd
		if ctx.block_id then
			-- An empty path means the directory of the pane's foreground process.
			local dir = rex.block.call("com.superlogical.terminal", "list_dir", {
				block_id = ctx.block_id,
				path = "",
			})
			cwd = dir and dir.path
		end

		local layer, err = rex.session.new_layer({
			session_id = ctx.session_id,
			bounds = { 0.05, 0.05, 0.9, 0.9 }, -- x, y, width, height
			focus = true,
			layout = rex.layout.block({
				flavor = "com.superlogical.terminal.shell",
				options = { command = { "lazygit" }, cwd = cwd },
			}),
		})
		if not layer then
			error(err)
		end
		return layer
	end,
})

rex.bind("alt+g", "lazygit")
