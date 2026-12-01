hl.window_rule({
  name = "pavucontrol",
  match = { class = "^(org.pulseaudio.pavucontrol)$" },
  float = true,
  size = "740 1020",
})

hl.window_rule({
  name = "vpn",
  match = { class = "^(com.cisco.secureclient.gui)$" },
  workspace = 10,
})

hl.window_rule({
  name = "slack",
  match = { class = "^(slack)$" },
  workspace = 10,
})

return {}
