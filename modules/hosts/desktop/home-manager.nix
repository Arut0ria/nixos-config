{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.nixos-desktop-home =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      inherit (config) me;
    in
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "bak";
        overwriteBackup = true;

        users.${me.username} = {
          home = {
            username = "${me.username}";
            homeDirectory = "/home/${me.username}";
            stateVersion = "26.05";
          };

          # Overrides
          btop-use-cuda = lib.mkForce true;

          imports = with self.homeModules; [
            me-module
            sddm-face

            btop
            cava
            fastfetch
            ranger
            mangohud
            discord
            firefox
            kitty-config

            matugen
          ];
        };
      };

      specialisation = {
        kde.configuration = {
          home-manager = {
            sharedModules = [
              inputs.plasma-manager.homeModules.plasma-manager
            ];
          };
        };

        niri.configuration = {
          home-manager = {
            users.${me.username} = {
              imports = with self.homeModules; [
                niri-home-config
              ];
            };
          };
        };

        hyprland.configuration = {
          home-manager = {
            users.${me.username} = {
              imports = with self.homeModules; [
                matugen
              ];
            };
          };
        };
      };
    };
}
