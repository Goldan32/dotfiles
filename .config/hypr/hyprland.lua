-- Hyprland overwrites normal require
local require = __require

-- Add dir to lua plugin system
local entry = os.getenv("HOME") .. "/.local/lua-utils"
package.path = entry .. "/?.lua;" .. package.path

local utils = require("utils")

local hy3_path = utils.pick({
  normal = "/run/current-system/sw/lib/libhy3.so",
  corpo = "/opt/hyprland-0.56.2/lib/libhy3.so",
})
utils.info("Loading hy3 at " .. hy3_path)
hl.plugin.load(hy3_path)

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

utils.info("Loading autostart")
require("land.autostart")

utils.info("Loading window_rules")
require("land.window_rules")

utils.info("Loading env_vars")
require("land.env_vars")

utils.info("Loading look")
require("land.look")

utils.info("Loading input")
require("land.input")

utils.info("Loading keybinds")
require("land.keybinds")
