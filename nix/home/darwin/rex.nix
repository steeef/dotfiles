{lib, ...}: {
  # CustomUserPreferences can't write data values
  home.activation.rexCustomThemes = lib.hm.dag.entryAfter ["writeBoundary"] ''
    run /usr/bin/defaults write com.superlogical.rex Workspace.customThemes \
      -data "$(/usr/bin/xxd -p ${./rex-themes.json} | tr -d '\n')"
  '';
}
