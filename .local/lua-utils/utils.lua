local M = {}

local VALID_MODES = { normal = true, corpo = true }

local function read_mode()
  local path = os.getenv("HOME") .. "/.local/.hyprland_mode"
  local f = io.open(path, "r")
  if not f then
    return "normal"
  end
  local line = f:read("*l") or ""
  f:close()
  line = line:gsub("^%s+", ""):gsub("%s+$", "")
  return VALID_MODES[line] and line or "normal"
end

local mode = read_mode()

M.mode = mode

--- Pick a value from `values` by the current mode.
--- Example: utils.pick({ normal = "a.png", corpo = "b.png" })
--- Returns nil if the table has no entry for the current mode.
function M.pick(values)
  return values[mode]
end

--- Pick a function by the current mode and call it.
--- A mode with no entry is simply skipped.
function M.run(fns)
  local fn = fns[mode]
  if fn then
    return fn()
  end
end

return M
