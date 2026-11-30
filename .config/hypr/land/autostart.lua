hl.on("hyprland.start", function()
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("cd $HOME/.local/start-page && python3 -m http.server 8088 --bind 127.0.0.1")
end)

return {}
