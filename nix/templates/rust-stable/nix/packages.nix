{
  perSystem =
    { config, ... }:
    let
      nciOutputs = config.nci.outputs;
    in
    {
      packages.default = nciOutputs."my-crate".packages.release;
    };
}
