{
  nixpkgs,
  stylix,
  inputs,
  home-manager,
  systemModules,
  userName,
  overlays,
  lib,
  vscode-utils,
  ...
}:
let
  inherit (vscode-utils) buildVscodeMarketplaceExtension;
in
nixpkgs.lib.nixosSystem {
  specialArgs = inputs;
  modules = (
    systemModules
    ++ [
      (import ./system)
      {
        nixpkgs.overlays = [
          (final: prev: {
            base16-schemes = prev.base16-schemes.overrideAttrs (oldAttrs: {
              src = final.fetchFromGitHub {
                owner = "tinted-theming";
                repo = "schemes";
                rev = "fabeb64a0d40965b56f62b5785b7a8ba103579fd";
                hash = "sha256-mSz5si52rlWH1HA+pNV/7PEd9JYWQsRTZDG+nY4fWRM=";
              };
            });
            vscode-extensions = prev.vscode-extensions // {
              vscjava = prev.vscode-extensions.vscjava // {
                # Install bundle failure ... org.objectweb.asm_9.10.1.jar fix!!!
                vscode-java-test = buildVscodeMarketplaceExtension {
                  mktplcRef = {
                    publisher = "vscjava";
                    name = "vscode-java-test";
                    version = "0.47.0";
                    hash = "sha256-UL9sCPstd857xs8KTckpkLPR+UkA1GvjIhE9HFtAJ0s=";
                  };
                  meta = {
                    license = lib.licenses.mit;
                  };
                };
              };
            };
            icecream = prev.icecream.overrideAttrs (oldAttrs: {
              patches = (oldAttrs.patches or [ ]) ++ [
                ./patches/icecream-create-env-nix.patch
              ];
            });
          })
        ]
        ++ overlays;
      }
      stylix.nixosModules.stylix
      home-manager.nixosModules.home-manager
      {
        home-manager = {
          sharedModules = [
            ../home-manager/modules/browser.nix
            ../home-manager/modules/dev.nix
            ../home-manager/modules/editors.nix
            ../home-manager/modules/git.nix
            ../home-manager/modules/packages.nix
            ../home-manager/modules/programs.nix
            ../home-manager/modules/shell.nix
            ../home-manager/modules/ssh.nix
            ../home-manager/modules/styling.nix
            ../home-manager/modules/window-manager.nix
            ../home-manager/modules/xdg.nix
          ];
          extraSpecialArgs = inputs;
          useGlobalPkgs = true;
          useUserPackages = true;
          users.${userName} = import ../home-manager/users/${userName}.nix;
          backupFileExtension = "bkp";
        };
      }
    ]
  );
}
