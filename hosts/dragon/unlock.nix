{ config, lib, ... }:
{
  boot.initrd.systemd.enable = true;
  boot.initrd.kernelModules = [ "tg3" ];
  boot.initrd.systemd.network = {
    enable = true;
    networks."10-uplink" = {
      matchConfig.MACAddress = "c8:1f:66:ed:c2:29";
      networkConfig.DHCP = "ipv4";
    };
  };

  boot.initrd.network.ssh = {
    enable = true;
    port = 2222;
    authorizedKeys = lib.unique (
      config.users.users.rsk.openssh.authorizedKeys.keys
      ++ config.users.users.root.openssh.authorizedKeys.keys
    );

    hostKeys = [ "/etc/secrets/initrd/ssh_host_ed25519_key" ];
  };
}
