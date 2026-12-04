{
  pkgs,
  config,
  hyprland,
  hyprPkgs,
  ...
}:
{
  programs = {
    nix-ld.enable = true;
    screen.enable = true;
    uwsm.enable = true;
    wireshark.enable = true;
    hyprland = {
      enable = true;
      withUWSM = true;
      package = hyprPkgs.hyprland;
      portalPackage = hyprPkgs.xdg-desktop-portal-hyprland;
    };
    neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
    };
    steam = {
      enable = true;
      extraCompatPackages = with pkgs; [ proton-ge-bin ];
    };
    git = {
      enable = true;
      config.gpg.format = "ssh";
    };
    ssh = {
      startAgent = true;
      extraConfig = "
       Host github.com
	     User git 
       IdentityFile ~/.ssh/id_ed25519

       Host agent-blue.lan
	     User root 
       IdentityFile ~/.ssh/root@agent-blue.lan
      ";
    };
    zsh = {
      enable = true;
      # dotDir = "${config.xdg.configHome}/zsh";
      enableCompletion = true;
      enableBashCompletion = true;
      vteIntegration = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
      histSize = 1000;
      shellAliases = {
        xo = "xdg-open";
        qute = "qutebrowser --qt-flag disable-gpu &> /dev/null & disown";
        nsh = "sudo -E zsh -c 'cd /etc/nixos && exec zsh'";
        ngl = "nix-env --list-generations -p /nix/var/nix/profiles/system";
        nrs = "nixos-rebuild switch";
        ngc = "nix-collect-garbage";
        ngcd = "nix-collect-garbage -d";
      };
      enableLsColors = true;
      promptInit = ''
        autoload -Uz vcs_info
        precmd() {vcs_info}
        zstyle ':vcs_info:git:*' formats '[%b]'
        setopt PROMPT_SUBST
        PROMPT=$'%{\e[5;3m%}%F{yellow}[%n]%f%F{blue}[%~]%f%F{green}''${vcs_info_msg_0_}%f %{\e[0m%}'
      '';
      ohMyZsh = {
        enable = true;
        plugins = [
          "git"
          "vi-mode"
        ];
      };
    };
  };
}
