{
  perSystem =
    { pkgs, self', ... }:
    {
      # Does not depend on the package, so it works while the build is broken.
      devShells.tools = pkgs.mkShell {
        packages = [ pkgs.tack ];
      };

      devShells.default = pkgs.mkShell {
        # The compiler and libraries come from the package.
        inputsFrom = [ self'.packages.default ];
        packages = [
          pkgs.nixfmt
          pkgs.tack
        ];
      };
    };
}
