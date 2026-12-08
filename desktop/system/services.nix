{
  pkgs,
  lib,
  userName,
  ...
}:
{
  services = {
    unbound = {
      enable = true;
    };
    resolved = {
      enable = true;
      settings = {
        Resolve = {
          DNSSEC = "allow-downgrade"; # safe default
          DNSOverTLS = "opportunistic"; # try DoT when available
        };
      };
    };
    automatic-timezoned.enable = true;
    xserver.xkb = {
      layout = "us, ru";
      variant = "grp:super_space_toggle";
      options = "caps:none";
    };
    keyd = {
      enable = true;
      keyboards = {
        default = {
          ids = [ "*" ];
          settings = {
            main = {
              capslock = "leftmeta";
              leftmeta = "capslock";
            };
          };
        };
      };
    };
    greetd.enable = true;
    displayManager = {
      enable = true;
      defaultSession = "hyprland-uwsm";
      dux-greeter = {
        enable = true;
        compositor.name = "hyprland";
        configHome = "/home/${userName}";
      };
    };
    printing.enable = true;
    printing.drivers = with pkgs; [
      epson-201401w
      epson-escpr
      epson-escpr2
    ];

    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      audio.enable = true;
      pulse.enable = true;
    };
    upower.enable = true;

    openssh = {
      enable = true;
      settings.PasswordAuthentication = false;
      settings.KbdInteractiveAuthentication = false;
    };
    xray = {
      enable = false;
      settingsFile = "/etc/xray/config.json";
    };
  };
  systemd.services = {
    # libretranslate.wantedBy = lib.mkForce [ ];
    cups.wantedBy = lib.mkForce [ ];
    icecc-daemon = {
      path = with pkgs; [
        file
        coreutils
      ];
    };
  };
}
