local M = {}

M.black = {
  [0] = "rgba(000000ff)",
  "rgba(1a1a1aff)",
  "rgba(333333ff)",
  "rgba(4d4d4dff)",
  "rgba(666666ff)",
  "rgba(808080ff)",
  "rgba(999999ff)",
  "rgba(b3b3b3ff)",
}
M.white = {
  [0] = "rgba(ffffffff)",
  "rgba(f2f2f2ff)",
  "rgba(f6f1e7ff)",
  "rgba(d9d9d9ff)",
  "rgba(ccccccff)",
  "rgba(bfbfbfff)",
  "rgba(b3b3b3ff)",
  "rgba(a6a6a6ff)",
}

hl.config({
  plugin = {
    hy3 = {
      tabs = {
        height = 12,
        padding = 0,
        radius = 2,
        border_width = 1,
        text_padding = 2,
        blur = false,

        colors = {
          active = M.white[2],
          active_border = M.white[2],
          active_text = M.black[0],

          active_alt_monitor = M.white[2],
          active_alt_monitor_border = M.white[2],
          active_alt_monitor_text = M.black[0],

          focused = M.black[3],
          focused_border = M.black[3],
          focused_text = M.black[0],

          inactive = M.black[2],
          inactive_border = M.black[2],
          inactive_text = M.white[0],
        },
      },
    },
  },
})

hl.config({
  general = {
    gaps_in = 1,
    gaps_out = 2,

    -- Switching left stays on left if last left is reached
    no_focus_fallback = true,

    border_size = 1,

    col = {
      active_border = M.white[2],
      inactive_border = M.black[3],
    },

    -- Resize windows by clicking and dragging on borders and gaps
    resize_on_border = true,
    extend_border_grab_area = 3,

    allow_tearing = false,

    layout = "hy3",
  },

  decoration = {
    rounding = 4,

    active_opacity = 1.0,
    inactive_opacity = 1.0,

    blur = {
      enabled = false,
      size = 3,
      passes = 1,
      vibrancy = 0.1696,
    },
  },

  animations = {
    enabled = true,
  },

  misc = {
    vrr = 0,
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    disable_autoreload = true,
    disable_hyprland_guiutils_check = true,
  },

  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
  },
})

-- A lower number for SPEED means a faster animation
hl.animation({ leaf = "windows", enabled = true, speed = 4, bezier = "default", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "default", style = "slidevert" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 8, bezier = "default", style = "fade" })

return M
