{ ... }:
{
  flake.homeModules.niri-home-config =
    {
      pkgs,
      ...
    }:
    {
      config = {
        gtk = {
          enable = true;
          theme = {
            name = "adw-gtk3";
            package = pkgs.adw-gtk3;
          };

          gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
          gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
        };

        qt = {
          enable = true;
          style.name = "adwaita-dark";
        };

        programs = {
          kitty = {
            extraConfig = ''
              include current-theme.conf
            '';

            settings = {
              background_opacity = 0.9;
            };
          };
        };
      };
    };
}
