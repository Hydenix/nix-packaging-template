{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.<package>;
      <package> = self.modules.homeManager.<package>;
    };

    # Use it as `package = pkgs.<package>` once the overlay is applied.
    overlays.default = final: _prev: {
      <package> = final.callPackage ./<package>/_package.nix { src = inputs.src-<package>; };
    };
  };
}