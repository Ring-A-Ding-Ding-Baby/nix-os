{
  pkgs,
  hostName,
  userName,
  ...
}:
{
  networking = {
    inherit hostName;
  };

  users.users = {
    root.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIItOWAAC9pQixlrPyMX1Y9VHBXpvBRCh0E0q0DL+H9oZ root@agent-blue"
    ];

    ${userName}.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIUrVYsbOk82sZ5wS6LfYoE3nnF8fEhmvEaCHRDyL4El blue@agent-blue"
    ];
  };

  programs.ssh.extraConfig = "
       Host github.com
	     User git 
       IdentityFile ~/.ssh/root@github

       Host agent-blue.lan
	     User root 
       IdentityFile ~/.ssh/root@agent-blue
      ";

  nix.sshServe = {
    enable = true;
    keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIItOWAAC9pQixlrPyMX1Y9VHBXpvBRCh0E0q0DL+H9oZ root@agent-blue"
    ];
  };

  nix.settings = {
    secret-key-files = [
      "/etc/secrets/cache.shrimp-shack"
    ];
    substituters = [
      "ssh://nix-ssh@agent-blue.lan"
    ];
    trusted-substituters = [
      "ssh://nix-ssh@agent-blue.lan"
    ];
    trusted-public-keys = [
      "cache.agent-blue:eexZRE3cEx0bPTQ8aQ1TyRXDw5/pdd889Gco4RRDONM="
    ];
  };

  services.icecream = {
    daemon = {
      enable = true;
      user = "root"; # Set to root to enable receive of remote compile environments.
      netName = "shrimp-shack-daemon";
      openFirewall = true;
      openBroadcast = true;
    };
    #this host acts as the Coordinator
    scheduler = {
      enable = true;
      openFirewall = true;
    };
  };

  hardware = {
    xpadneo.enable = true;
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-vaapi-driver
        mesa
      ];
    };

    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Experimental = true;
        };
      };
    };
  };
}
