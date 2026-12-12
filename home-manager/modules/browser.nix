{
  programs.qutebrowser = {
    enable = true;
    loadAutoconfig = false;
    searchEngines = {
      DEFAULT = "https://google.com/search?q={}";
      dd = "https://duckduckgo.com/?q={}";
      mvn = "https://mvnrepository.com/search?q={}";
      nixpkgs = "https://search.nixos.org/packages?channel=unstable&query={}";
      nixwiki = "https://nixos.wiki/index.php?search={}";
      wp = "https://en.wikipedia.org/w/index.php?search={}";
    };
    settings = {
      scrolling.smooth = true;
      content.autoplay = false;
      tabs.show = "switching";
      statusbar.show = "in-mode";
      url.start_pages = "https://никспобеда.рф";
      fileselect.handler = "external";

      fileselect.multiple_files.command = [
        "wezterm"
        "start"
        "--always-new-process"
        "--class"
        "popup"
        "yazi"
        "--chooser-file"
        "{}"
      ];
      fileselect.folder.command = [
        "wezterm"
        "start"
        "--always-new-process"
        "--class"
        "popup"
        "yazi"
        "--cwd-file"
        "{}"
      ];
      fileselect.single_file.command = [
        "wezterm"
        "start"
        "--always-new-process"
        "--class"
        "popup"
        "yazi"
        "--chooser-file"
        "{}"
      ];
    };
  };
}
