local M = {}

-- Logger

local state_home = os.getenv("XDG_STATE_HOME")
if not state_home or state_home == "" then
  state_home = os.getenv("HOME") .. "/.local/state"
end

local dir = state_home .. "/hypr"
M.path = dir .. "/config.log"

local session = os.getenv("HYPRLAND_INSTANCE_SIGNATURE") or "unknown"
local header = "=== Hyprland session " .. session .. " ==="

local function open(mode)
  local file, err = io.open(M.path, mode)
  if not file then
    os.execute("mkdir -p '" .. dir:gsub("'", "'\\''") .. "'")
    file, err = io.open(M.path, mode)
  end
  if not file then
    print("logger: cannot open " .. M.path .. ": " .. tostring(err))
  end
  return file
end

local function is_current_session()
  local file = io.open(M.path, "r")
  if not file then
    return false
  end
  local first = file:read("l")
  file:close()
  return first == header
end

if not is_current_session() then
  local file = open("w")
  if file then
    file:write(header, "\n")
    file:close()
  end
end

local function stringify(value, depth, seen)
  if type(value) ~= "table" then
    if depth > 0 and type(value) == "string" then
      return string.format("%q", value)
    end
    return tostring(value)
  end
  if seen[value] then
    return "<cycle>"
  end
  if depth >= 3 then
    return "{...}"
  end

  seen[value] = true
  local parts = {}
  for k, v in pairs(value) do
    parts[#parts + 1] = tostring(k) .. " = " .. stringify(v, depth + 1, seen)
  end
  seen[value] = nil
  return "{ " .. table.concat(parts, ", ") .. " }"
end

local function write(level, ...)
  local parts = {}
  for i = 1, select("#", ...) do
    parts[i] = stringify((select(i, ...)), 0, {})
  end

  local file = open("a")
  if not file then
    return
  end
  file:write(os.date("%Y-%m-%d %H:%M:%S"), " [", level, "] ", table.concat(parts, " "), "\n")
  file:close()
end

function M.debug(...)
  write("DEBUG", ...)
end
function M.info(...)
  write("INFO", ...)
end
function M.warn(...)
  write("WARN", ...)
end
function M.error(...)
  write("ERROR", ...)
end

-- Runs fn(...) and logs a traceback if it fails.
-- Returns the same values as pcall.
function M.try(fn, ...)
  return xpcall(fn, function(err)
    M.error(debug.traceback(tostring(err), 2))
    return err
  end, ...)
end

local VALID_MODES = { normal = true, corpo = true }

-- Hyprland mode based decider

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
