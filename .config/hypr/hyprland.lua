-- Hyprland overwrites normal require
local require = __require

-- Add dir to lua plugin system
local entry = os.getenv("HOME") .. ".local/lua-utils"
if not package.path:find(entry, 1, true) then
  package.path = entry .. package.path
end

local utils = require("utils")

local hy3_path = utils.pick({
  normal = "/run/current-system/sw/lib/libhy3.so",
  corpo = "/opt/hyprland-0.56.2/lib/libhy3.so",
})
hl.plugin.load(hy3_path)

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

require("land.autostart")
require("land.window_rules")
require("land.env_vars")
require("land.look")
require("land.input")
require("land.keybinds")
