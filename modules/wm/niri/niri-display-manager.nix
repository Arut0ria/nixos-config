{ inputs, ... }:
{
  flake.nixosModules.niri-display-manager =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    {
      config = {
        services.displayManager = {
          defaultSession = "niri";
          sddm = {
            enable = true;
            wayland.enable = true;
          };
        };
      };
    };
}
