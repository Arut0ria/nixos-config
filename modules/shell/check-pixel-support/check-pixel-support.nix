{ inputs, self, ... }: {
  perSystem = { pkgs, ... }: {
    packages.check-pixel-support = (
      inputs.nix-wrappers-modules.lib.wrapPackage (
        {
          config,
          lib,
          wlib,
          ...
        }:
        {
          inherit pkgs;
          package = pkgs.writeCBin "check-pixel-support" (builtins.readFile ./check-pixel-support.c);
          # imports = [ wlib.modules.default ];
        }
      )
    );
  };
}
