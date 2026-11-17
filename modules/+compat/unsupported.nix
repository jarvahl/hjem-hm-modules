{ ... }:
{
  hjemHm.modules = [
    ({ config, lib, ... }: {
      config = {
        assertions = [
          {
            assertion = !(config.programs.home-manager.enable or false);
            message = "hjem-hm-modules does not run Home Manager; programs.home-manager.enable is unsupported.";
          }
        ];

        warnings = lib.optional (
          lib.attrByPath [ "targets" "darwin" "defaults" ] { } config != { }
        ) "targets.darwin.defaults is not supported by the Hjem adapter yet; its value was ignored.";
      };
    })
  ];
}
