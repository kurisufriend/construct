{ lib, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./override.nix
    ./storage.nix
    ../../roles/initrd-ssh.nix
    ../../roles/users.nix
    ../../roles/common.nix
    ../../roles/sshd.nix
    ../../roles/tailscale.nix
  ];

  users.users.rsk.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGAY5+mcQFJjXNAQf5CUu+d/5qTE8mah0rxEeVDs1nvU rsk@cozen"
  ];

  services.tailscale.authKeyFile = lib.mkForce null;

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.05";

  boot.loader.systemd-boot.configurationLimit = 10;

  boot.kernelPackages = pkgs.linuxPackages;
  environment.systemPackages = with pkgs; [ smartmontools rsync ];
  services.smartd.enable = true;
  zramSwap.enable = true;
}
