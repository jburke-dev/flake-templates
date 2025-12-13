inputs:
let
  flakePart = inputs.flake-parts.lib.mkFlake { inherit inputs; } (
    { self, ... }:
    let
      templates = {
        default = {
          path = ./templates/default;
          description = ''
            A minimal flake using flake-parts and git-hooks.
          '';
        };
        rust-stable = {
          path = ./templates/rust-stable;
          description = ''
            A flake with rust tooling and package outputs using nix-cargo-integration.
          '';
        };
      };
    in
    {
      imports = [
        inputs.git-hooks-nix.flakeModule
        ./devshell.nix
      ];
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      flake = { inherit templates; };
    }
  );
in
flakePart
