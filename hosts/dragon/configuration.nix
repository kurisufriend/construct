{ lib, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./storage.nix
    ./unlock.nix
    ../../roles/users.nix
    ../../roles/common.nix
    ../../roles/sshd.nix
    ../../roles/tailscale.nix
  ];

  users.users.rsk.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGAY5+mcQFJjXNAQf5CUu+d/5qTE8mah0rxEeVDs1nvU rsk@cozen"
  ];

  # Enroll interactively; the shared age secret has not been provisioned.
  services.tailscale.authKeyFile = lib.mkForce null;

  networking.hostName = "dragon";
  networking.hostId = "99da5859";
  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.05";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 10;

  boot.kernelPackages = pkgs.linuxPackages;
  environment.systemPackages = with pkgs; [ smartmontools rsync ];
  services.smartd.enable = true;
  services.zfs.autoScrub = { enable = true; pools = [ "birdcage" ]; };
  zramSwap.enable = true;
}
