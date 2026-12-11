hl.window_rule({
  name = "pavucontrol",
  match = { class = [[^(org\.pulseaudio\.)?pavucontrol$]] },
  float = true,
  size = "740 1020",
})

hl.window_rule({
  name = "vpn",
  match = { class = "^(com.cisco.secureclient.gui)$" },
  workspace = "special:vpn",
})

hl.window_rule({
  name = "slack",
  match = { class = "slack" },
  workspace = 9,
})

hl.window_rule({
  name = "spotify-special",
  match = {
    class = "^([Ss]potify)$",
  },
  workspace = "special:magic",
})

return {}
