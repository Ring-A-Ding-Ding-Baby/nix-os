{
  programs = {
    zsh.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
    };
    wezterm = {
      enable = true;
      enableZshIntegration = true;
      extraConfig = ''
        local act = wezterm.action
        local config = wezterm.config_builder()
        config.enable_tab_bar = true
        config.hide_tab_bar_if_only_one_tab = true
        config.keys = {
          { key = 'c', mods = 'SUPER', action = act.ActivateCopyMode },
          { key = 'w', mods = 'SUPER', action = act.SpawnWindow},
        }
        config.color_scheme = 'dank-theme'
        config.window_background_opacity = 0.5
        config.automatically_reload_config = true
        local theme_file = wezterm.config_dir .. '/colors/dank-theme.toml'
        wezterm.add_to_config_reload_watch_list(theme_file)
        return config
      '';
    };
  };

}
