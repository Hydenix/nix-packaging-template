# Nix packaging template

Packages a program whose source lives in another repo. The source is downloaded
at a pinned commit and never copied here. As it stands, it builds
[hydectl](https://github.com/HyDE-Project/hydectl), so you can check that the
template works before changing it.

## Use it for another program

1. `.tack/pins.toml`: point `inputs.src` at the source repo.
2. `nix/_project.nix`: name, executable, description, homepage, license.
3. `nix/_package.nix`: how to build it. Go by default; see
   `nix/_cmake.example.nix` for CMake. Add the program's libraries.
4. Lock the new source and build:

       nix develop .#tools -c tack update src
       git add -A
       nix build -L

For Go, set `vendorHash = lib.fakeHash;` first, build, and paste the hash shown
after `got:`.

Add a `LICENSE` file for your own Nix files.

## Commands

    nix build            # build into ./result
    nix develop          # compiler, libraries, tack, nixfmt (or `direnv allow`)
    nix fmt
    tack update src      # move to the source's newest commit

## Layout

| File                   | Purpose                                      |
|------------------------|----------------------------------------------|
| `flake.nix`            | loads the pins and every file in `nix/`      |
| `.tack/`               | what to download, and the exact commits      |
| `nix/<package>/_project.nix`     | names the program                            |
| `nix/<package>/_package.nix`     | how to build it                              |
| `nix/<package>/package.nix`      | `packages`, `checks`, `overlays.default`     |
| `nix/<package>/modules.nix`      | `programs.<name>.enable`                     |
| `nix/devshell.nix`     | dev shell                                    |
| `nix/formatter.nix`    | `nix fmt`                                    |
| `nix/parts.nix`        | supported systems                            |

Files starting with `_` are not loaded as flake-parts modules.
