{
  pkgs,
  lib,
  ...
}:
{
  programs = {
    java = {
      enable = true;
      package = pkgs.openjdk25;
    };

    gradle = {
      enable = true;
      settings = {
        "systemProp.jna.library.path" = lib.makeLibraryPath [ pkgs.udev ];
        "org.gradle.java.installations.paths" = lib.concatMapStringsSep "," (p: p.home) (
          with pkgs;
          [
            jdk8_headless
            jdk11_headless
            jdk17_headless
            jdk21_headless
          ]
        );
      };
    };
  };
}
