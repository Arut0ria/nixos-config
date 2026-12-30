{
  inputs,
  self,
  moduleWithSystem,
  ...
}:
{
  flake.wrapperModules.hyprland-config = moduleWithSystem (
    perSystem@{ inputs', self', ... }:
    nixos@{ pkgs, lib, ... }:
    {
      options = { };
      config = {
        "hyprland.lua".path = pkgs.replaceVars ./hyprland.lua {
          config-root = ./.;
        };
      };
    }
  );

  perSystem =
    { pkgs, system, ... }:
    let
      pkgs-unstable = import inputs.nixpkgs-unstable { inherit system; };
    in
    {
      packages.hyprland = inputs.nix-wrappers-modules.wrappers.hyprland.wrap {
        inherit pkgs;
        package = pkgs-unstable.hyprland;
        imports = [ self.wrapperModules.hyprland-config ];
      };
    };
}
