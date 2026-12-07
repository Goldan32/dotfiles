local utils = require("utils")
local progs = require("land.programs")

utils.run({
  normal = function()
    hl.on("hyprland.start", function()
      hl.exec_cmd("hyprpaper")
      hl.exec_cmd("cd $HOME/.local/start-page && python3 -m http.server 8088 --bind 127.0.0.1")
    end)
  end,
  corpo = function()
    hl.on("hyprland.start", function()
      hl.exec_cmd("cd $HOME/.local/start-page && python3 -m http.server 8088 --bind 127.0.0.1")
      hl.exec_cmd(progs.ciscoVpn)
      hl.exec_cmd(progs.waybar)
      hl.exec_cmd("slack")
      hl.exec_cmd(
        "firefox 'https://outlook.office.com/mail' 'https://outlook.office.com/calendar'",
        { workspace = "9 silent" }
      )
    end)
  end,
})
