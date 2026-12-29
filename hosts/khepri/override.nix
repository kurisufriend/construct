{ hostName, ... }:
{
  imports = [ ../../roles/zfs-root.nix ];
  networking.hostName = hostName;
  networking.hostId = "bb28e342";
}
