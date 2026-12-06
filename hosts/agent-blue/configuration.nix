# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  pkgs,
  hostName,
  config,
  lib,
  userName,
  ...
}:

{
  networking = {
    inherit hostName;
  };

  users.users = {
    root.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHpEz+wlysMcbWTztLqLFJqq/uj/IhOqdP0BI0Duukiq root@shrimp-shack"
    ];

    ${userName}.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMInp2eAInMxk/zXRR+zzQCnQPdKlEeLm4rG1qTVbokJ shrimp@shrimp-shack"
    ];
  };

  programs.ssh.extraConfig = "
       Host github.com
	     User git 
       IdentityFile ~/.ssh/root@github

       Host shrimp-shack.lan
	     User root 
       IdentityFile ~/.ssh/root@shrimp-shack
      ";

  nix.sshServe = {
    enable = true;
    keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHpEz+wlysMcbWTztLqLFJqq/uj/IhOqdP0BI0Duukiq root@shrimp-shack"
    ];
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.icecream = {
    daemon = {
      enable = true;
      user = "root"; # Set to root to enable receive of remote compile environments.
      netName = "agent-blue-daemon";
      openFirewall = true;
      openBroadcast = true;
    };
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.xpadneo.enable = true;
  nix.settings = {
    secret-key-files = [
      "/etc/secrets/cache.agent-blue"
    ];
    substituters = [
      "ssh://nix-ssh@shrimp-shack.lan"
    ];
    trusted-substituters = [
      "ssh://nix-ssh@shrimp-shack.lan"
    ];
    trusted-public-keys = [
      "cache.shrimp-shack:OFHIf0XOslJe4+JgjgIZDyGTbei92O4ycrkj/m8GRKc="
    ];
  };

  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    nvidiaSettings = true;
    powerManagement.enable = true;
    branch = "legacy_580";
  };
}
