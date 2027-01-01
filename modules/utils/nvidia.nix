{ ... }:
{
  flake.nixosModules.nvidia-config =
    { config, lib, ... }:
    {
      config = {
        hardware.graphics = {
          enable32Bit = true;
          # driSupport = true;
          enable = true;
        };

        boot.kernelParams = [
          "nvidia.NVreg_EnableGpuFirmware=0"
          "nvidia.NVreg_EnableResizableBar=1"
          "nvidia-drm.modeset=1"
          "nvidia-drm.fbdev=1"
        ];

        hardware.nvidia = {
          package = config.boot.kernelPackages.nvidiaPackages.stable;
          # package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
          #   version = "570.133.07";
          #   sha256_64bit = "sha256-LUPmTFgb5e9VTemIixqpADfvbUX1QoTT2dztwI3E3CY=";
          #   sha256_aarch64 = "sha256-yTovUno/1TkakemRlNpNB91U+V04ACTMwPEhDok7jI0=";
          #   openSha256 = "sha256-9l8N83Spj0MccA8+8R1uqiXBS0Ag4JrLPjrU3TaXHnM=";
          #   settingsSha256 = "sha256-XMk+FvTlGpMquM8aE8kgYK2PIEszUZD2+Zmj2OpYrzU=";
          #   persistencedSha256 = "sha256-G1V7JtHQbfnSRfVjz/LE2fYTlh9okpCbE4dfX9oYSg8=";
          # };

          # package = config.boot.kernelPackages.nvidiaPackages.stable;
          # package = config.boot.kernelPackages.nvidiaPackages.legacy_580;

          # package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
          #   version = "615.71.09";
          #   sha256_64bit = "sha256-zc7tIrvrYSSNGm3qvCWWZz46ZQFpjucayNL9wo87cP4=";
          #   settingsSha256 = "sha256-LK1LU8mDkM/XVRKPBtuOZh9nIP/lGFLAJnmasEX8jhg=";
          #   openSha256 = "sha256-3gByMYIwFzRaLdDG+roCEOuKRRJDrljG9AlLnRZTirM=";
          #   persistencedSha256 = "sha256-615.71.09-fake-hash-for-nix-build-step==";
          # };

          modesetting.enable = true;
          powerManagement = {
            enable = true;
          };
          open = true;
          nvidiaSettings = true;
        };

        # Adding env vars for GBM
        environment.sessionVariables = {
          GBM_BACKEND = "nvidia-drm";
          __GLX_VENDOR_LIBRARY_NAME = "nvidia";
          NIXOS_OZONE_WL = "1";
        };

        services.xserver.videoDrivers = [ "nvidia" ];
      };
    };
}
