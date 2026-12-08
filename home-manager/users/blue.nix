{
  home = {
    stateVersion = "25.05";
  };

  programs.ssh = {
    settings = {
      "shrimp-shack.lan" = {
        HostName = "shrimp-shack.lan";
        User = "shrimp";
        IdentityFile = "~/.ssh/shrimp@shrimp-shack";
      };
    };
  };

}
