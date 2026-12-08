{
  pkgs,
  hyprPkgs,
  ...
}:
{
  home.sessionVariables.NIXOS_OZONE_WL = "1";
  services = {
    gpg-agent = {
      enable = true;
      pinentry.package = pkgs.pinentry-bemenu;
      pinentry.program = "pinentry-bemenu";
    };
    playerctld.enable = true;
  };
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
    configType = "lua";
    package = hyprPkgs.hyprland;
    portalPackage = hyprPkgs.xdg-desktop-portal-hyprland;
  };

  home.file = {
    ".config/hypr" = {
      source = pkgs.fetchFromGitHub {
        owner = "Ring-A-Ding-Ding-Baby";
        repo = "hyprdots";
        rev = "b2448dc5bd8b7b838a1eef7b43bff9da4fd8abcf";
        hash = "sha256-kG819HehggVxrHsH5cuPhPv4f/5z+4R8WIOCim/M+ps=";
      };
      recursive = true;
    };
    ".config/dms/config.d/settings.json".source = ../dms/settings.json;
  };
}
