local require = __require

local utils = require("land.utils")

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
