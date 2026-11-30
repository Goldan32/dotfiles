local M = {}

M.terminal = "PATH=$HOME/.local/bin:$PATH; $HOME/.config/hypr/scripts/launch_kitty.sh"
M.terminalNew = "kitty"
M.fileManager = "thunar"
M.menu = "rofi -theme normal -show drun"
M.browser = "firefox"
M.soundSettings = "pavucontrol"
M.bluetoothSettings = "blueman-manager"
M.backupTerminal = "gnome-terminal"
M.lockScreen = "$HOME/.config/hypr/scripts/lock_screen.sh"
M.wifiSettings = "wezterm --config-file $HOME/.config/wezterm/wezterm-hyprland.lua start -- nmtui"
M.volumeScript = "$HOME/.config/hypr/scripts/volume.sh"
M.timeScript = "$HOME/.config/hypr/scripts/time_and_battery.sh"
M.laptopMonitorSwitch = "$HOME/.config/hypr/scripts/laptop_monitor_switch.sh toggle"

return M
