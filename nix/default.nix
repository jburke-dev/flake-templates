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
        k8s-manifests = {
          path = ./templates/k8s-manifests;
          description = ''
            A flake with yaml linting and forgejo workflow for deploying k8s manifests.
          '';
        };
        iac = {
          path = ./templates/iac;
          description = ''
            A flake with IaC tooling for running workflows based on ansible and terraform.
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
