{
  ...
}:
{
  flake.nixosModules.emulation =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      options = {
        retroarch-enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };

        pcsx2-enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };

        rpcs3-enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };

        ryubing-enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
        };
      };

      config =
        let
          customPkgs = pkgs.appendOverlays [
            (final: prev: {
              retroarch-bare = prev.retroarch-bare.overrideAttrs (oldAttrs: {
                src = prev.fetchFromGitHub {
                  owner = "libretro";
                  repo = "RetroArch";
                  rev = "ccebe0a7073026596270ea65a0d4cabfe83e3401";
                  hash = "sha256-D3BDsiL5mcKUGXNYsrU4Y5F4STZXPRzcGZBebzORa6g=";
                };
                configureFlags = lib.filter (
                  x:
                  !(x == "--disable-builtinmbedtls" || x == "--enable-systemmbedtls" || x == "--disable-builtinzlib")
                ) (oldAttrs.configureFlags);
              });
            })
          ];
        in
        {
          environment.systemPackages = lib.mkMerge (
            with customPkgs;
            [
              (lib.optionals config.retroarch-enable [
                (retroarch.withCores (
                  cores: with cores; [
                    beetle-psx-hw
                    beetle-psx
                    swanstation
                    citra
                    snes9x2010
                    nestopia
                    picodrive
                    desmume
                  ]
                ))
              ])
              (lib.optionals config.rpcs3-enable [ rpcs3 ])
              (lib.optionals config.pcsx2-enable [ pcsx2 ])
              (lib.optionals config.ryubing-enable [ ryubing ])
              [
                melonds
                dolphin-emu
              ]
            ]
          );
        };
    };
}
