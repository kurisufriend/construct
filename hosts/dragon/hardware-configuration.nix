{ config, lib, modulesPath, ... }:
{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot.initrd.availableKernelModules = [ "ehci_pci" "mpt3sas" "usbhid" "uas" "sd_mod" ];
  boot.kernelModules = [ "kvm-intel" ];
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  boot.initrd.luks.devices.cryptroot = {
    device = "/dev/disk/by-partlabel/dragon-root";
    crypttabExtraOpts = [ "timeout=0" ];
  };
  fileSystems."/" = { device = "/dev/mapper/cryptroot"; fsType = "ext4"; };
  fileSystems."/boot" = {
    device = "/dev/disk/by-partlabel/dragon-efi";
    fsType = "vfat";
    options = [ "umask=0077" ];
  };
  swapDevices = [ ];
}
