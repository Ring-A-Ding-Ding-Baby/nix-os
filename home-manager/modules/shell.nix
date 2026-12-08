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

        config.enable_tab_bar = true
        config.hide_tab_bar_if_only_one_tab = true
        config.keys = {
          { key = 'c', mods = 'SUPER', action = act.ActivateCopyMode },
          { key = 'w', mods = 'SUPER', action = act.SpawnWindow},
        }
      '';
    };
  };

}
