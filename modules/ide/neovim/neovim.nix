{
  inputs,
  self,
  moduleWithSystem,
  ...
}:
{
  flake.modules.neovim = moduleWithSystem (
    perSystem@{
      # system,
      inputs',
      self',
      ...
    }:
    nixos@{
      pkgs,
      lib,
      ...
    }:
    let
      ressources = self'.packages.ressources;
      pkgs-unstable = inputs'.nixpkgs-unstable.legacyPackages;
    in
    {
      options = {
        impure = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Use impure config for quick testing.";
        };
      };

      config = {
        runtimePkgs =
          with pkgs;
          [
            ripgrep
            nixd
            nixfmt
            stylua
            tree-sitter
            lazygit

            clang-tools
            pyright
            ruff

            lua-language-server
            svelte-language-server
            typescript-language-server
            vscode-css-languageserver
            tailwindcss-language-server
            kdePackages.qtdeclarative

            # Ruby packages
            solargraph # lsp
            rubocop # formatter

            ressources
          ]
          ++ (with pkgs-unstable; [
            astro-language-server
          ]);

        env = {
          HEADER_PATH = "${ressources}/share/header.ansi";
        };

        # specs.snacks = {
        #   before = [ "INIT_MAIN" ];
        #   data = with pkgs.vimPlugins; [
        #     snacks-nvim
        #   ];
        # };

        specs.plugins = {
          data = with pkgs.vimPlugins; [
            blink-cmp
            oil-nvim
            lualine-nvim
            nvim-web-devicons
            snacks-nvim
            which-key-nvim
            indent-blankline-nvim
            nvim-treesitter.withAllGrammars
            nvim-lint
            conform-nvim
            gitsigns-nvim
            lazygit-nvim
            mini-pairs
            nvim-lspconfig
            telescope-nvim
            nvim-colorizer-lua
            vim-sleuth

            catppuccin-nvim
          ];
        };

        settings = {
          config_directory = lib.mkDefault ./.;
          aliases = [
            "vi"
            "vim"
          ];
        };
      };
    }
  );

  perSystem =
    { pkgs, ... }:
    {
      packages.neovim = inputs.nix-wrappers-modules.wrappers.neovim.wrap {
        inherit pkgs;
        imports = [ self.modules.neovim ];
      };
    };
}
