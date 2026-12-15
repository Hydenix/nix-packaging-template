{ inputs, ... }:
let
  project = import ./_project.nix;
  build =
    pkgs:
    pkgs.callPackage ./_package.nix {
      inherit project;
      inherit (inputs) src;
    };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        ${project.name} = build pkgs;
        default = self'.packages.${project.name};
      };
      checks.${project.name} = self'.packages.default;
    };

  # For consumers that want it built with their own nixpkgs.
  flake.overlays.default = final: _prev: { ${project.name} = build final; };
}
