{
  pkgs,
  lib,
  config,
  ...
}:
let
  c = config.lib.stylix.colors;
  genPalette =
    fmtfun: attrset:
    (lib.concatLines (
      lib.attrsets.mapAttrsToList fmtfun (
        lib.attrsets.filterAttrs (n: v: builtins.match "base[[:xdigit:]][[:xdigit:]]" n == [ ]) attrset
      )
    ));
in
{
  home.pointerCursor = {
    enable = true;
    name = "Nordzy-cursors-hyprcursor";
    package = pkgs.nordzy-cursor-theme;
    gtk.enable = true;
    x11.enable = true;
  };
  stylix = {
    enable = false;
    autoEnable = false;
    polarity = "dark";
    targets = {
      hyprlock.enable = false;
      neovim.enable = false;
      hyprland.enable = false;
      waybar.enable = false;
    };
  };
  xdg.configFile."stylix/palette.css".text = genPalette (
    name: value: "@define-color ${name} ${value};"
  ) c.withHashtag;

  xdg.configFile."stylix/palette.conf" = {
    enable = true;
    text = lib.concatLines [
      (genPalette (name: value: "\$${name}H = #${value}") c.withHashtag)
      (genPalette (name: value: "\$${name} = rgb(${value})") c)
    ];
  };

  xdg.configFile."stylix/palette.lua" = {
    enable = true;
    text = lib.concatLines [
      "return {"
      (genPalette (
        name: value: "${name} = \"rgba(${c."${name}-rgb-r"},${c."${name}-rgb-g"},${c."${name}-rgb-b"},1)\","
      ) c)
      "}"
    ];
  };

}
