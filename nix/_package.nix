# CHANGE ME: how to build. This one is for Go.
# For CMake (C/C++), replace this file with the content of _cmake.example.nix.
{
  lib,
  buildGoModule,
  project,
  src,
}:
buildGoModule {
  pname = project.name;
  inherit (project) version;
  inherit src;

  # For a new project set this to `lib.fakeHash`, run `nix build`, and paste
  # the hash shown after "got:".
  vendorHash = "sha256-jKOE/7ayBc9lTPf8vxYUA+sFj8KeSrYuQVJNC633dYo=";
  proxyVendor = true;

  meta = {
    inherit (project) description homepage mainProgram;
    license = lib.licenses.${project.license};
    platforms = lib.platforms.linux;
  };
}
