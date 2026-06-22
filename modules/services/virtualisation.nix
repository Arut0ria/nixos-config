{
  ...
}:
{
  flake.nixosModules.virtualisation =
    {
      pkgs,
      lib,
      ...
    }:
    {

      config = {
        # Qemu, docker and other packages
        environment.systemPackages = with pkgs; [
          qemu
          quickemu
          # docker

          distrobox
          distrobox-tui
          podman-compose
        ];

        virtualisation = {
          # docker = {
          #   enable = lib.mkDefault true;
          #   storageDriver = lib.mkDefault "btrfs";
          # };

          podman = {
            enable = lib.mkDefault true;
            dockerCompat = lib.mkDefault true;
            defaultNetwork.settings.dns_enabled = true;

          };

          libvirtd.enable = lib.mkDefault true;
        };

        programs.virt-manager.enable = lib.mkDefault true;
      };
    };
}
