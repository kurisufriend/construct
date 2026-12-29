{ lib, ... }:
let
  pool = "birdcage";
  secure = "${pool}/secure";
  datasets = [ "host/nix" "nfs/share" "nfs/appdata" "nfs/media" "nfs/backup" "nfs/scratch" ];
  mounts = lib.genAttrs (map (name: "/${name}") datasets) (mount: {
    device = "${secure}${mount}";
    fsType = "zfs";
    neededForBoot = mount == "/host/nix";
  });
in {
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.devNodes = "/dev/disk/by-id";
  boot.zfs.forceImportRoot = false;
  boot.zfs.requestEncryptionCredentials = [ secure ];
  boot.zfs.passwordTimeout = 0;
  services.zfs.autoScrub = { enable = true; pools = [ pool ]; };

  fileSystems = mounts // {
    "/nix" = {
      device = "/host/nix";
      fsType = "none";
      options = [ "bind" ];
      depends = [ "/host/nix" ];
      neededForBoot = true;
    };
  };
}
