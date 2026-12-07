{
  xdg.configFile."herdr/config.toml".text = ''
    onboarding = false

    [ui.sound]
    enabled = false

    [keys]
    new_tab = ["prefix+c", "cmd+t"]
    new_workspace = ["prefix+shift+n", "cmd+n"]
    next_workspace = ["cmd+alt+down"]
    previous_workspace = ["cmd+alt+up"]
    switch_workspace = ["prefix+shift+1..9", "cmd+1..9"]
    split_vertical = ["prefix+v", "cmd+w"]
    focus_pane_left = ["prefix+h", "cmd+h"]
    focus_pane_right = ["prefix+l", "cmd+l"]
    goto = ["prefix+g", "cmd+k"]
  '';
}
