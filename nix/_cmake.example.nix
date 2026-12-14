# Example for CMake projects. Copy over _package.nix to use it.
{
  lib,
  stdenv,
  cmake,
  pkg-config,
  project,
  src,
}:
stdenv.mkDerivation {
  pname = project.name;
  inherit (project) version;
  inherit src;

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  # CHANGE ME: the libraries the program needs. Add each one to the arguments
  # above too.
  buildInputs = [ ];

  meta = {
    inherit (project) description homepage mainProgram;
    license = lib.licenses.${project.license};
    platforms = lib.platforms.linux;
  };
}
