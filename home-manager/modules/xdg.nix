{ pkgs, ... }: {
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";
    keymap = {
      mgr.prepend_keymap = [
        {
          run = ''search --via=fd --args="--no-ignore"'';
          on = [ "n" ];
          desc = "FUCK GIT IGNORE";
        }
      ];
    };
    settings = {
      opener = {
        xdg-open = [
          {
            run = "xdg-open %s1";
            orphan = true;
            desc = "xdg-open";
          }
        ];
        editor = [
          {
            run = "$EDITOR %s";
            block = true;
            desc = "edit";
          }
        ];
      };
      open.prepend_rules = [
        {
          mime = "text/*";
          use = [
            "xdg-open"
            "editor"
          ];
        }
      ];
    };
  };
  xdg = {
    enable = true;
    portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-termfilechooser
      ];
      config.common = {
        default = [ "*" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
      };
    };
    configFile."xdg-desktop-portal-termfilechooser/config" = {
      force = true;
      text = ''
        [filechooser]
        cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
        default_dir=$HOME
        env=TERMCMD='${pkgs.wezterm}/bin/wezterm start --always-new-process --class popup --'
        open_mode=default
        save_mode=default
      '';
    };
    desktopEntries.yazi = {
      name = "Yazi";
      genericName = "File Manager";
      comment = "Terminal file manager";
      categories = [
        "System"
        "FileManager"
        "FileTools"
        "ConsoleOnly"
      ];
      terminal = true;
      exec = "${pkgs.wezterm}/bin/wezterm start --class popup -- ${pkgs.yazi}/bin/yazi %u";
      mimeType = [ "inode/directory" ];
    };
    mimeApps = {
      enable = true;
      defaultApplications = {
        "inode/directory" = [ "yazi.desktop" ];
        "text/html" = [ "org.qutebrowser.qutebrowser.desktop" ];
        "x-scheme-handler/http" = [ "org.qutebrowser.qutebrowser.desktop" ];
        "x-scheme-handler/https" = [ "org.qutebrowser.qutebrowser.desktop" ];
        "x-scheme-handler/about" = [ "org.qutebrowser.qutebrowser.desktop" ];
        "x-scheme-handler/unknown" = [ "org.qutebrowser.qutebrowser.desktop" ];
        "application/pdf" = [ "com.github.johnfactotum.Foliate.desktop" ];
        "image/*" = [ "org.qutebrowser.qutebrowser.desktop" ];
        "video/*" = [ "vlc.desktop" ];
        "audio/*" = [ "vlc.desktop" ];
      };
    };
  };

}
