let
  mkHost = {
    endpoint,
    install-to ? "/dev/sda",
    fde ? "pass",
    style ? "uefi",
    swap ? "none"
  }: {
    inherit endpoint install-to fde style swap;
  };
in
  {
    "dragon" = mkHost {endpoint = "dragon"; install-to = "/dev/disk/by-id/ata-INTEL_SSDSC2BF180A4L_CVDA41250B2T1802GN"; fde = "pass";};
    "keeton" = mkHost {endpoint = "keeton"; swap = "hibernate";};
    "armsmaster" = mkHost {endpoint = "armsmaster";};
    "imp" = mkHost {endpoint = "imp"; fde = "tpm";};
    "regent" = mkHost {endpoint = "regent"; fde = "tpm";};
    "cozen" = mkHost {endpoint = "cozen"; install-to = "/dev/nvme0n1"; fde = "pass"; swap = "hibernate";};
  }
