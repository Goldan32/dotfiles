local progs = require("land.programs")
local hy3 = hl.plugin.hy3
local exec = hl.dsp.exec_cmd

-- hy3 groups
hl.bind("ALT + A", hy3.make_group("v", { ephemeral = "force" }))
hl.bind("SHIFT + ALT + A", hy3.make_group("h", { ephemeral = "force" }))

-- Programs / misc
hl.bind("ALT + N", exec(progs.terminal))
hl.bind("SHIFT + ALT + N", exec(progs.terminalNew))
hl.bind("CONTROL + ALT + T", exec(progs.backupTerminal))
hl.bind("ALT + W", hl.dsp.window.close())
hl.bind("SUPER + E", exec(progs.fileManager))
hl.bind("SUPER + X", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + R", exec(progs.menu))
hl.bind("SUPER + I", exec(progs.menu))
hl.bind("ALT + B", exec(progs.browser))
hl.bind("SUPER + HOME", exec(progs.lockScreen))
hl.bind("SUPER + 2", exec(progs.soundSettings))
hl.bind("SUPER + 1", exec(progs.bluetoothSettings))
hl.bind("SUPER + 3", exec(progs.wifiSettings))
hl.bind("SUPER + P", exec(progs.laptopMonitorSwitch))
hl.bind("SUPER + Q", exec(progs.timeScript))
hl.bind("SUPER + M", exec(progs.switchAudio))

-- Move focus (right hand hjkl) and move windows
for key, dir in pairs({ H = "l", L = "r", K = "u", J = "d" }) do
  hl.bind("ALT + " .. key, hy3.move_focus(dir, { visible = true }))
  hl.bind("SHIFT + ALT + " .. key, hy3.move_window(dir, { once = true }))
end

-- Move focus (left hand), warping the cursor
for key, dir in pairs({ S = "l", G = "r", D = "u", F = "d" }) do
  hl.bind("ALT + " .. key, hy3.move_focus(dir, { visible = true, warp = true }))
end

-- Workspaces: { modifier, key, workspace }
local workspaces = {
  { "ALT", "U", 1 },
  { "ALT", "I", 2 },
  { "ALT", "O", 3 },
  { "ALT", "P", 4 },
  { "SUPER", "5", 5 },
  { "SUPER", "6", 6 },
  { "SUPER", "7", 7 },
  { "SUPER", "8", 8 },
  { "ALT", "9", 9 },
  { "SUPER", "4", 10 },
}
for _, w in ipairs(workspaces) do
  local mod, key, id = w[1], w[2], w[3]
  hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = id }))
  hl.bind(mod .. " + SHIFT + " .. key, hy3.move_to_workspace(tostring(id)))
end

-- Mouse side buttons / scroll through workspaces
hl.bind("mouse:275", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("mouse:276", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Special workspace (scratchpad)
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Resize active window (repeats while held)
hl.bind("CONTROL + SHIFT + L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })
hl.bind("CONTROL + SHIFT + H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind("CONTROL + SHIFT + K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
hl.bind("CONTROL + SHIFT + J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })

-- Move/resize windows with SUPER + LMB/RMB and dragging
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Tab groups
hl.bind("ALT + T", hy3.make_group("tab"))
hl.bind("SHIFT + ALT + T", hy3.change_group("untab"))
hl.bind("ALT + R", hy3.focus_tab({ direction = "right" }))
hl.bind("ALT + E", hy3.focus_tab({ direction = "left" }))

-- Media player control
hl.bind("XF86AudioPlay", exec("playerctl play-pause"))
hl.bind("XF86AudioNext", exec("playerctl next"))
hl.bind("XF86AudioPrev", exec("playerctl previous"))

-- Volume controls with indicator
hl.bind("XF86AudioMute", exec(progs.volumeScript .. " mute"))
hl.bind("XF86AudioLowerVolume", exec(progs.volumeScript .. " down"), { repeating = true })
hl.bind("XF86AudioRaiseVolume", exec(progs.volumeScript .. " up"), { repeating = true })

-- Screenshots
-- Entire screen
hl.bind("SHIFT + Print", exec([[grim - | tee $HOME/.screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png | wl-copy]]))
-- Selected region
hl.bind("Print", exec([[grim -g "$(slurp)" - | tee $HOME/.screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png | wl-copy]]))
-- Active window (rewritten: the original only parsed the `at:` line, so the size was missing; needs jq)
hl.bind(
  "CTRL + Print",
  exec(
    [[grim -g "$(hyprctl activewindow -j | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')" - | tee $HOME/.screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png | wl-copy]]
  )
)

-- Brightness
hl.bind(
  "XF86MonBrightnessUp",
  exec(
    [[bash -c 'brightnessctl set +5% && dunstify -r 9999 -h int:value:$(brightnessctl get | awk "{print int(\$1 * 100 / $(brightnessctl max))}") "Brightness"']]
  )
)
hl.bind(
  "XF86MonBrightnessDown",
  exec(
    [[bash -c 'brightnessctl set 5%- && dunstify -r 9999 -h int:value:$(brightnessctl get | awk "{print int(\$1 * 100 / $(brightnessctl max))}") "Brightness"']]
  )
)

-- Float, resize to 2300x1434 and center
hl.bind("SUPER + F", function()
  hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
  hl.dispatch(hl.dsp.window.resize({ x = 2300, y = 1434 })) -- no `relative` = exact size
  hl.dispatch(hl.dsp.window.center())
end)
