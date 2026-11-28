{
  description = "Garage UI: web interface for Garage S3 object storage";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: rec {
        garage-ui = pkgs.callPackage ./nix/package.nix { };
        default = garage-ui;
      });

      overlays.default = final: _prev: {
        garage-ui = final.callPackage ./nix/package.nix { };
      };

      nixosModules = rec {
        garage-ui =
          { lib, pkgs, ... }:
          {
            imports = [ ./nix/module.nix ];
            services.garage-ui.package =
              lib.mkDefault
                self.packages.${pkgs.stdenv.hostPlatform.system}.garage-ui;
          };
        default = garage-ui;
      };

      formatter = forAllSystems (pkgs: pkgs.nixfmt);
    };
}
