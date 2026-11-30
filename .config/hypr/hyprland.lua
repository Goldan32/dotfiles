hl.plugin.load("/run/current-system/sw/lib/libhy3.so")

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

local require = __require
require("land.autostart")
require("land.window_rules")
require("land.env_vars")
require("land.look")
require("land.input")
require("land.keybinds")
