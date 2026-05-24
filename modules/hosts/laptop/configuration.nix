{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.nixos-laptop-configuration =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      inherit (config) me;
      zsh = (
        self.packages.${pkgs.stdenv.hostPlatform.system}.zsh.wrap {
          zsh-char-size = 12 * 1.33;
        }
      );
    in
    {
      imports = with self.nixosModules; [
        # Modules
        # stylix-base-config
        # stylix-font-config
        # stylix-plasma-config
        #
        # kwin-effects-forceblur-overlay
        # plasma-kde-config

        french-locale

        dlna
        pipewire
        virtualisation
        avahi
        printing
        devenv

        caching

        # emulation
        # game-packages
        steam
      ];

      nix.settings = {
        experimental-features = [ "nix-command flakes" ];
      };

      # Boot config
      boot = {
        kernelPackages = pkgs.linuxPackages_zen;
        kernelParams = [ ];
        kernelModules = [ "kvm-intel" ];
        extraModulePackages = [ ];

        loader = {
          # No systemd-boot lanzaboote takes precedence
          # systemd-boot.enable = true;
          efi.canTouchEfiVariables = true;
          timeout = 10;
          grub = {
            enable = true;
            device = "nodev";
            efiSupport = true;
            # enableCryptoDisk = true;
            useOSProber = true;
          };
        };

        supportedFilesystems = [
          "btrfs"
          "vfat"
          "ntfs"
        ];

        initrd = {
          systemd.enable = true;
          kernelModules = [ ];
          availableKernelModules = [
            "nvme"
            "xhci_pci"
            "ahci"
            "usb_storage"
            "usbhid"
            "sd_mod"
          ];
        };

        # lanzaboote = lib.mkIf (builtins.hasAttr "lanzaboote" config.boot) {
        #   enable = true;
        #   pkiBundle = "/var/lib/sbctl";
        # };
      };

      # Network config
      networking = {
        firewall = {
          enable = true;
          allowedTCPPorts = [
            22
          ];
        };
        networkmanager.enable = true;
        hostName = "nixos-laptop";
      };

      # Packages
      environment.systemPackages = lib.mkMerge [
        (with self.packages.${pkgs.stdenv.hostPlatform.system}; [
          getagal
          neovim
        ])

        [ zsh ]

        (with pkgs; [
          git
          wget
          vlc
          blender
          nh
          p7zip
          rar
          htop
          libreoffice
          tree
          imagemagick

          sbctl

          tty-clock
          deluge
          playerctl

          vulkan-tools
          wineWowPackages.stable
          winetricks
          wineWowPackages.waylandFull

          gimp
          inkscape
          easyeffects
          lmms
          vital

          wl-clipboard
        ])
      ];

      fonts = {
        enableDefaultPackages = true;
        packages =
          with pkgs;
          [
            noto-fonts-cjk-serif
            noto-fonts-cjk-sans
            noto-fonts-color-emoji
            departure-mono
          ]
          # Adding nerd fonts for icons
          ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

        fontconfig = {
          enable = true;
          defaultFonts = {
            monospace = [ "Departure Mono" ];
            serif = [ "Noto Serif" ];
            sansSerif = [ "Noto Sans" ];
          };
        };
      };

      # Users
      programs.zsh.enable = true;
      environment.pathsToLink = [ "/share/zsh" ];

      users.users = {
        ${me.username} = {
          isNormalUser = true;
          initialPassword = "theo";
          extraGroups = [
            "wheel"
            "docker"
            "libvirtd"
          ];

          shell = zsh;
          # shell = self.packages.${pkgs.stdenv.hostPlatform.system}.zsh;
          ignoreShellProgramCheck = true;
        };
      };

      services.openssh = {
        enable = true;
        settings.PasswordAuthentication = true;
      };

      # programs = {
      #   ssh.startAgent = true;
      # };

      xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        xdgOpenUsePortal = true;
        config = {
          common = {
            default = [
              "gtk"
            ];
          };
        };
      };

      security.polkit.enable = true;
      # stylix.fonts.sizes.applications = lib.mkForce 11;
      # stylix.fonts.sizes.terminal = lib.mkForce 10;

      specialisation = {
        kde.configuration = {
          imports = with self.nixosModules; [
            stylix-base-config
            stylix-font-config
            stylix-plasma-config

            kwin-effects-forceblur-overlay
            plasma-kde-config
          ];

          programs = {
            ssh.startAgent = true;
          };

          stylix.fonts.sizes.applications = lib.mkForce 11;
          stylix.fonts.sizes.terminal = lib.mkForce 10;
        };

        niri.configuration = {
          programs.niri = {
            enable = true;
            package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
          };
        };
      };

      nixpkgs.hostPlatform = "x86_64-linux";
      nixpkgs.config.allowUnfree = true;
      system.stateVersion = "25.11";
    };
}
