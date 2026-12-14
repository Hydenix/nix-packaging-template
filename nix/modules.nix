# `programs.<name>.enable` for NixOS and Home Manager.
{ self, ... }:
let
  inherit (import ./_project.nix) name;

  # The options are the same in both; only the package list differs.
  mkModule =
    packageList:
    { config, lib, pkgs, ... }:
    let
      cfg = config.programs.${name};
    in
    {
      options.programs.${name} = {
        enable = lib.mkEnableOption name;
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
          defaultText = lib.literalExpression "packages.\${system}.default";
          description = "The package to install.";
        };
      };

      config = lib.mkIf cfg.enable (packageList cfg.package);
    };
in
{
  flake = {
    modules.nixos.${name} = mkModule (package: {
      environment.systemPackages = [ package ];
    });
    modules.homeManager.${name} = mkModule (package: {
      home.packages = [ package ];
    });

    nixosModules.default = self.modules.nixos.${name};
    homeModules.default = self.modules.homeManager.${name};
  };
}
