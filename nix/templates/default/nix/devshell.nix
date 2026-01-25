{
  perSystem =
    {
      config,
      self',
      inputs',
      pkgs,
      ...
    }:
    {
      pre-commit = {
        settings.hooks = {
          statix.enable = true;
          commitizen.enable = true;
          nixfmt.enable = true;
          markdownlint = {
            enable = true;
            settings.configuration = {
              line-length = false;
            };
          };
        };
        check.enable = true;
      };
      devShells.default = pkgs.mkShell {
        shellHook = ''
          ${config.pre-commit.installationScript}
        '';

        packages = with pkgs; config.pre-commit.settings.enabledPackages ++ [ nil ];
      };
    };
}
