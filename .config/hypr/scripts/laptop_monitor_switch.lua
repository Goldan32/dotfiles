local M = {}

local OUTPUT = "eDP-1"
local MODE = "1920x1200@60"
local saved_brightness = nil

local function backlight_name()
  local ok, p = pcall(io.popen, "ls /sys/class/backlight 2>/dev/null")
  if not ok or not p then
    return nil
  end
  local name = p:read("*l")
  p:close()
  return name
end

local backlight = backlight_name()

local function read_brightness()
  if not backlight then
    return nil
  end
  local f = io.open("/sys/class/backlight/" .. backlight .. "/brightness", "r")
  if not f then
    return nil
  end
  local v = f:read("*n")
  f:close()
  return v
end

local function is_on()
  for _, m in ipairs(hl.get_monitors()) do
    if m.name == OUTPUT then
      return true
    end
  end
  return false
end

function M.turn_off()
  if not is_on() then
    return
  end

  saved_brightness = read_brightness()
  hl.monitor({ output = OUTPUT, disabled = true })
end

function M.turn_on()
  if is_on() then
    return
  end

  hl.monitor({
    output = OUTPUT,
    mode = MODE,
    position = "0x0",
    scale = 1,
    disabled = false,
  })

  if backlight and saved_brightness then
    local value = saved_brightness
    hl.timer(function()
      hl.exec_cmd(("brightnessctl -d %s set %d"):format(backlight, value))
    end, { timeout = 500, type = "oneshot" })
  end
end

function M.toggle()
  if is_on() then
    M.turn_off()
  else
    M.turn_on()
  end
  hl.exec_cmd("kill -9 `pgrep waybar` && sleep 4 && setsid -f waybar < /dev/null > /dev/null 2>&1")
end

return M
