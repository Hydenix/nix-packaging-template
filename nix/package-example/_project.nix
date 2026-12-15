# CHANGE ME: everything that names the program.
{
  # Package name, and the NixOS / Home Manager option `programs.<name>`.
  name = "package-example";
  # The executable in $out/bin.
  mainProgram = "package-example";
  description = "Command line tool for HyDE";
  homepage = "https://github.com/HyDE-Project/package-example";
  # An attribute of lib.licenses.
  license = "gpl3Only";
  version = "unstable";
}
