--!nonstrict

---@diagnostic disable: undefined-global
---@diagnostic disable: lowercase-global

-- =============================================================================

local path = noctalia.expandPath("~/.local/bin")

function onQuery(text)
	local dirs = noctalia.listDir(path)
	local entries = {}
	for _, dir in ipairs(dirs) do
		table.insert(entries, {
			id = dir,
			title = dir,
			glyph = "bolt",
			score = noctalia.fuzzyScore(text, dir),
		})
	end
	launcher.setResults(text, entries)
end

function onActivate(id)
	if id == "" then
		return
	end
	local cmd = string.format("%s/%s &", path, id)
	noctalia.runAsync(cmd)
end

-- vim:set ft=lua:
