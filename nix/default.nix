{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.package-example;
      package-example = self.modules.homeManager.package-example;
    };

    # Use it as `package = pkgs.package-example` once the overlay is applied.
    overlays.default = final: _prev: {
      package-example = final.callPackage ./package-example/_package.nix { src = inputs.src-package-example; };
    };
  };
}