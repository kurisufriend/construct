{ hostName, ... }:
{
  networking.hostName = hostName;
  networking.hostId = "99da5859";
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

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
  boot.initrd.kernelModules = [ "tg3" ];
  boot.initrd.systemd.network.networks."10-uplink".matchConfig.MACAddress = "c8:1f:66:ed:c2:29";
}
