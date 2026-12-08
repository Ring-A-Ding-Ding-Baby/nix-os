{
  programs = {
    git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        user = {
          email = "ebachvictor@gmail.com";
          name = "Ring-A-Ding-Ding-Baby";
        };
        pull.rebase = true;
      };
    };
    diff-so-fancy = {
      enable = true;
      enableGitIntegration = true;
    };
  };

}
