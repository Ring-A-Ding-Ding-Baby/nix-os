{
  pkgs,
  lib,
  ...
}:
{
  programs = {
    zsh.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
    };
    foliate = {
      enable = true;
    };
    qutebrowser = {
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

    neovim = {
      enable = true;
      withRuby = true;
      withPython3 = true;
      initLua = ''
        require('config.lazy')
      '';
    };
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
    ssh = {
      settings = {
        "github.com" = {
          HostName = "github.com";
          User = "git";
          IdentityFile = "~/.ssh/github";
        };
      };
    };
    diff-highlight = {
      enable = true;
      enableGitIntegration = true;
    };
    gpg.enable = true;
    home-manager.enable = true;
    java.enable = true;
    java.package = pkgs.openjdk25;
    gradle = {
      enable = true;
      #TIS DOPE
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

    wezterm = {
      enable = true;
      enableZshIntegration = true;
      extraConfig = ''
        local act = wezterm.action

        config.enable_tab_bar = true 
        config.hide_tab_bar_if_only_one_tab = true
        config.keys = {
          { key = 'c', mods = 'SUPER', action = act.ActivateCopyMode },
          { key = 'w', mods = 'SUPER', action = act.SpawnWindow},
        }
      '';
    };
    yazi = {
      enable = true;
      enableZshIntegration = true;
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

    wlogout.enable = true;
  };
}
