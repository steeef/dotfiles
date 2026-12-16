{
  programs.wezterm = {
    enable = true;
    extraConfig = ''
      local wezterm = require 'wezterm'
      local mux = wezterm.mux

      local config = {}

      if wezterm.config_builder then
        config = wezterm.config_builder()
      end

      -- flip to true to auto-attach tmux on new windows/panes; false opens a
      -- plain login shell (e.g. to test herdr/drag-and-drop without tmux nesting)
      local auto_attach_tmux = false

      config.font = wezterm.font 'Monaco'
      config.font_size = 10.0
      config.color_scheme = 'Catppuccin Macchiato'
      config.window_close_confirmation = 'NeverPrompt'
      config.window_decorations = 'RESIZE'
      config.term = 'xterm-256color'
      config.front_end = 'OpenGL'
      config.use_resize_increments = false
      config.default_prog = auto_attach_tmux
        and {
          '/bin/zsh',
          '-l',
          '-c',
          'tmux attach -t main || tmux new -s main',
        }
        or { '/bin/zsh', '-l' }
      config.enable_tab_bar = false
      config.window_padding = {
        left = 0,
        right = 0,
        top = 0,
        bottom = 0,
      }
      config.freetype_load_target = 'Light'
      config.freetype_render_target = 'Light'
      local function apply_hinting(window)
        if not window then
          return
        end
        local dims = window:get_dimensions()
        local overrides = window:get_config_overrides() or {}
        local dpi = dims and dims.dpi or nil
        local low_dpi = dpi and dpi <= 140
        local desired_load = low_dpi and 'Mono' or 'Light'
        local desired_render = low_dpi and 'Mono' or 'Light'
        local changed = false
        if overrides.freetype_load_target ~= desired_load or overrides.freetype_render_target ~= desired_render then
          overrides.freetype_load_target = desired_load
          overrides.freetype_render_target = desired_render
          changed = true
        end
        overrides.window_padding = {
          left = 0,
          right = 0,
          top = 0,
          bottom = 0,
        }
        if changed then
          window:set_config_overrides(overrides)
          wezterm.log_warn(
            string.format(
              'dpi=%s load=%s render=%s',
              dpi or 'nil',
              desired_load,
              desired_render
            )
          )
        end
      end
      wezterm.on('gui-startup', function(cmd)
        mux.spawn_window(cmd or {})
      end)
      wezterm.on('window-created', function(window, _)
        apply_hinting(window)
      end)
      wezterm.on('window-config-reloaded', function(window, pane)
        apply_hinting(window)
      end)
      wezterm.on('window-resized', function(window, pane)
        apply_hinting(window)
      end)
      config.font_rules = {
        {
          italic = true,
          font = wezterm.font {
            family = 'Monaco',
            weight = 'Regular',
            style = 'Normal',
          },
        },
        {
          intensity = 'Bold',
          font = wezterm.font {
            family = 'Monaco',
            weight = 'Regular',
            style = 'Normal',
          },
        },
      }
      config.bypass_mouse_reporting_modifiers = 'SUPER'
      config.quote_dropped_files = 'Posix'
      -- herdr binds cmd chords itself
      config.enable_kitty_keyboard = true
      config.disable_default_key_bindings = true
      config.keys = {
        { key = 'v', mods = 'SUPER', action = wezterm.action.PasteFrom 'Clipboard' },
        { key = '=', mods = 'SUPER', action = wezterm.action.IncreaseFontSize },
        { key = '-', mods = 'SUPER', action = wezterm.action.DecreaseFontSize },
        { key = '0', mods = 'SUPER', action = wezterm.action.ResetFontSize },
      }
      return config
    '';
  };
}
