update-templates:
    #!/usr/bin/env bash
    for dir in ./nix/templates/*; do
      nix flake update --flake "$dir"
    done
    nix flake update
