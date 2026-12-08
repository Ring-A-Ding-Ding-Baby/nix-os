{
  home = {
    stateVersion = "25.05";
    sessionPath = [
      "$HOME/.local/bin"
    ];
  };
  programs.ssh = {
    settings = {
      "agent-blue.lan" = {
        HostName = "agent-blue.lan";
        User = "blue";
        IdentityFile = "~/.ssh/blue@agent-blue";
      };
    };
  };
}
