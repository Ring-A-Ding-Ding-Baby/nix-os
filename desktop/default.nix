{
  nixpkgs,
  waybar-module-music,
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
          waybar-module-music.overlays.default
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
            # jdt-language-server = prev.jdt-language-server.overrideAttrs (
            #   oldAttrs:
            #   let
            #     version = "1.62.0";
            #     timestamp = "202610131109";
            #   in
            #   {
            #     inherit version;
            #
            #     src = prev.fetchurl {
            #       url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
            #       hash = "sha256-9Yfa/YQQYzwsK/AF6FOiu7A83e6Ikz1Jv+bZyxzwk0I=";
            #     };
            #   }
            # );
          })
        ]
        ++ overlays;
      }
      stylix.nixosModules.stylix
      home-manager.nixosModules.home-manager
      {
        home-manager = {
          extraSpecialArgs = inputs;
          useGlobalPkgs = true;
          useUserPackages = true;
          users.${userName} = import ./home;
          backupFileExtension = "bkp";
        };
      }
    ]
  );
}
