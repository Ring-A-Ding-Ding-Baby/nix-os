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
        rev = "5b08a51f4fa111af0e27c0ad0925a01b144d1d33";
        hash = "sha256-UlQEZxBACKBhDUiPG3ONFONe/mdCIx3NblGFbbfIVW0=";
      };
      recursive = true;
    };
    ".config/matugen/".source = ../matugen;
    ".config/dms/config.d/settings.json".source = ../dms/settings.json;
  };
}
