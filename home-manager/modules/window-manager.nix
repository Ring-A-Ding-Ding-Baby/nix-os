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
        rev = "a9ef0497eda270bc293fa68350e3f0f33b652a68";
        hash = "sha256-R2Q/Aekv+OhyAy4pcyrNJDUhsY2OcQlsC/rxbE30yWI=";
      };
      recursive = true;
    };
    ".config/matugen/".source = ../matugen;
    ".config/dms/config.d/settings.json".source = ../dms/settings.json;
  };
}
