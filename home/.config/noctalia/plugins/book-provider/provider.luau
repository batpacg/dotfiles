--!nonstrict

---@diagnostic disable: undefined-global
---@diagnostic disable: lowercase-global

-- =============================================================================

local path = noctalia.expandPath("~/Sync/livros")

function onQuery(text)
  local files = noctalia.listDir(path)
  local entries = {}
  for _, file in ipairs(files) do
    local fileScore = noctalia.fuzzyScore(text, file)
    if fileScore and fileScore >= 0 then
      table.insert(entries, {
        id = file,
        title = file,
        glyph = "file",
        score = fileScore,
      })
    end
  end
  launcher.setResults(text, entries)
end

function onActivate(id)
  if id == "" then
    return
  end
  local cmd = string.format("xdg-open '%s/%s'", path, id)
  noctalia.runAsync(cmd)
end

-- vim:set ft=lua:
