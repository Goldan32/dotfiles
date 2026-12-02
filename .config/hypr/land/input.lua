hl.config({
  input = {
    kb_layout = "us,hu",
    kb_options = "grp:win_space_toggle,caps:swapescape",
    follow_mouse = 1,
    mouse_refocus = false,
    sensitivity = 0.7, -- -1.0 - 1.0, 0 means no modification.
    accel_profile = "flat",
    repeat_rate = 50,
    repeat_delay = 280,

    touchpad = {
      natural_scroll = true,
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace",
})

-- Per-device input
hl.device({ name = "razer-razer-deathadder-v2", sensitivity = -0.5 })
hl.device({ name = "razer-razer-deathadder-v2-1", sensitivity = -0.5 })
hl.device({ name = "compx-2.4g-receiver-mouse", sensitivity = -0.2 })
hl.device({ name = "logitech-m720-triathlon-1", sensitivity = 0.3 })

return {}
