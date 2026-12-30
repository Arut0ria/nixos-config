{ inputs, self, ... }: {
  flake.homeModules.matugen =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      imports = [ inputs.matugen.nixosModules.default ];

      options = { };
      config =
        let
          inherit (config) me;
        in
        {
          home.packages = with pkgs; [
            matugen
          ];

          xdg.configFile = {
            "matugen/config.toml".text = ''
              [config]

              [templates.kitty]
              input_path = '${toString ./templates/kitty.conf}'
              output_path = '~/.config/kitty/colors.conf'

              [templates.hyprland]
              input_path = '${toString ./templates/hyprland.lua}'
              output_path = '~/.config/hypr/colors.lua'

              [templates.gtk3]
              input_path = '${toString ./templates/gtk-colors.css}'
              output_path = '~/.config/gtk-3.0/colors.css'

              [templates.gtk4]
              input_path = '${toString ./templates/gtk-colors.css}'
              output_path = '~/.config/gtk-4.0/colors.css'

              [templates.qt5ct]
              input_path = '${toString ./templates/qtct-colors.conf}'
              output_path = '~/.config/qt5ct/colors/matugen.conf'

              [templates.quickshell]
              input_path = '${toString ./templates/quickshell.json}'
              output_path = '~/.local/state/quickshell/generated/colors.json'

              [templates.qt6ct]
              input_path = '${toString ./templates/qtct-colors.conf}'
              output_path = '~/.config/qt6ct/colors/matugen.conf'
            '';
          };

          qt = {
            enable = true;
            qt5ctSettings = {
              Appearance = {
                color_scheme_path = "/home/${me.username}/.config/qt5ct/colors/matugen.conf";
                custom_palette = true;
              };
            };

            qt6ctSettings = {
              Appearance = {
                color_scheme_path = "/home/${me.username}/.config/qt5ct/colors/matugen.conf";
                custom_palette = true;
              };
            };
          };

          gtk = {
            enable = true;
            gtk3.extraCss = "@import 'colors.css';";
            gtk4.extraCss = "@import 'colors.css';";
          };
        };
    };
}
