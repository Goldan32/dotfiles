local M = {}

local utils = require("utils")

M.terminal = "PATH=$HOME/.local/bin:$PATH; $HOME/.config/hypr/scripts/launch_kitty.sh"
M.terminalNew = "kitty"
M.terminalNew = utils.pick({
  normal = "kitty",
  corpo = "$HOME/.local/bin/kitty",
})
M.fileManager = "thunar"
M.menu = utils.pick({
  normal = "rofi -theme normal -show drun",
  corpo = "wofi --show drun",
})
M.browser = "firefox"
M.soundSettings = "pavucontrol"
M.bluetoothSettings = "blueman-manager"
M.backupTerminal = "gnome-terminal"
M.lockScreen = "$HOME/.config/hypr/scripts/lock_screen.sh"
M.volumeScript = "$HOME/.config/hypr/scripts/volume.sh"
M.timeScript = "$HOME/.config/hypr/scripts/time_and_battery.sh"
M.waybar = utils.pick({
  normal = "waybar",
  corpo = "$HOME/.nix-profile/bin/waybar",
})
M.ciscoVpn = utils.pick({
  normal = "",
  corpo = "/opt/sisco/secureclient/bin/vpnui",
})
M.laptopMonitorSwitch = require("scripts.laptop_monitor_switch")

return M
