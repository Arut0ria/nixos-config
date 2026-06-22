{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.keychron = moduleWithSystem (
    perSystem@{ system, ... }:
    nixos@{
      # pkgs,
      # config,
      # lib,
      ...
    }:
    let
      pkgs-unstable = import inputs.nixpkgs-unstable { inherit system; };
    in
    {
      config = {
        environment.systemPackages = with pkgs-unstable; [
          keychron-udev-rules
        ];

        hardware.keyboard.qmk.keychronSupport = true;
        hardware.keyboard.qmk.enable = true;
      };
    }
  );
}
