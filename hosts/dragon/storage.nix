{ lib, ... }:
let
  nfsDatasets = [ "share" "appdata" "media" "backup" "scratch" ];
in {
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.devNodes = "/dev/disk/by-id";
  boot.zfs.forceImportRoot = false;
  boot.zfs.requestEncryptionCredentials = [ "birdcage/secure" ];
  boot.zfs.passwordTimeout = 0;

  fileSystems = {
    "/host/nix" = {
      device = "birdcage/secure/host/nix";
      fsType = "zfs";
      neededForBoot = true;
    };
    "/nix" = {
      device = "/host/nix";
      fsType = "none";
      options = [ "bind" ];
      depends = [ "/host/nix" ];
      neededForBoot = true;
    };
  } // lib.genAttrs (map (name: "/nfs/${name}") nfsDatasets) (mount: {
    device = "birdcage/secure/nfs/${builtins.baseNameOf mount}";
    fsType = "zfs";
  });
}
