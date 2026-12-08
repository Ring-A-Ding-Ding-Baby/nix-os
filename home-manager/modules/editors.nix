{ pkgs, ... }:
let
  vscodeExtensions =
    with pkgs;
    symlinkJoin {
      name = "vscode-extensions";
      paths = [
        vscode-extensions.vscjava.vscode-java-debug
        vscode-extensions.vscjava.vscode-java-test
        vscode-extensions.vadimcn.vscode-lldb
      ];
    };

in
{
  programs = {
    neovim = {
      enable = true;
      withRuby = true;
      withPython3 = true;
      initLua = ''
        require('config.lazy')
      '';
    };
  };

  home = {
    sessionPath = [
      "$HOME/.config/emacs/bin"
    ];
    sessionVariables.VISUAL = "emacs";
    file = {
      ".local/share/nvim/lazy/blink.cmp".source = "${pkgs.vimPlugins.blink-cmp}";
      ".local/share/vscode-extensions".source = "${vscodeExtensions}/share/vscode/extensions";
    };
  };

}
