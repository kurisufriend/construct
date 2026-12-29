# dragon

Dell R720xd, with a PERC H710 Mini D1 crossflashed to LSI IT firmware
20.00.07.00. Its original SAS address is `5b8ca3a0ec5dcb00`; the UEFI
boot ROM is 07.27.01.01.

## Storage

The Intel SSDSC2BF180A4L (`CVDA41250B2T1802GN`) is the LUKS2/ext4
root drive. Its old `keeton` contents were preserved as a SHA-256-verified
full disk image and a browsable copy in `/nfs/backup/keeton-ssd-2026-11-19`.
The additional browsable-copy checksum pass was skipped at the owner's request.
The EFI partition is unencrypted.
There is no disk-backed swap; zram provides compressed RAM swap.

`birdcage` is an eight-drive RAIDZ2 pool of 3 TB Hitachi SAS disks, with
`ashift=12`. The top-level dataset is an unmounted container. All data
datasets inherit AES-256-GCM encryption from `birdcage/secure`, whose
key format is `passphrase` and key location is `prompt`. Children inherit
`acltype=posixacl` and `xattr=sa` to preserve Linux ACLs and extended attributes.

| Dataset under `birdcage/secure` | Mount | Compression |
| --- | --- | --- |
| `host/nix` | `/host/nix`, bind-mounted at `/nix` | `zstd-3` |
| `nfs/share` | `/nfs/share` | `lz4` |
| `nfs/appdata` | `/nfs/appdata` | `lz4` |
| `nfs/media` | `/nfs/media` | `zstd-3` |
| `nfs/backup` | `/nfs/backup` | `zstd-3` |
| `nfs/scratch` | `/nfs/scratch` | `lz4` |

These six datasets use `legacy` mountpoints: their mount paths are managed
by `storage.nix`. Paths below `/nfs` are not
automatically exported; choose client access restrictions before enabling NFS.

The pool members, addressed independently of Linux drive-letter order, are:

```
wwn-0x5000cca03e43e424
wwn-0x5000cca03e485c28
wwn-0x5000cca03e485e70
wwn-0x5000cca03e9aec98
wwn-0x5000cca03e9af8f4
wwn-0x5000cca03e9ba26c
wwn-0x5000cca03e9bbb24
wwn-0x5000cca03e9bebe8
```

## Boot and unlock

Use UEFI boot. The initrd loads `mpt3sas`, imports `birdcage`, and asks for
the SSD's LUKS passphrase and the ZFS passphrase separately. Neither disk
password is stored in the Nix configuration, initrd, or root filesystem.
Keep independent records of both passwords: losing the SSD must not mean
losing access to the HDD pool.

The initrd obtains an IPv4 address over DHCP on the NIC with MAC
`c8:1f:66:ed:c2:29`. It accepts the existing repository root/rsk SSH keys
on port 2222. Connect and answer the pending password prompts with:

```sh
ssh -t -p 2222 root@SERVER_IP systemd-tty-ask-password-agent --watch
```

The SSH session disconnects when boot transitions to the installed system.
Normal SSH then runs on port 22. A DHCP reservation for this MAC is useful.

Generate a dedicated initrd host key in the installed root before installing
the bootloader (replace `/mnt` if the target is mounted elsewhere):

```sh
sudo install -d -m 0700 /mnt/etc/secrets/initrd
sudo ssh-keygen -t ed25519 -N '' -f /mnt/etc/secrets/initrd/ssh_host_ed25519_key
```

This key is included in the unencrypted boot image; it must not be reused as
the normal system SSH host key. It authenticates the early SSH server, not
the disk encryption. Record its public fingerprint separately.

`/nix` is on the HDD pool, so normal boot requires both the SSD and a usable,
unlocked `birdcage` pool. Root-on-SSD does not make the OS independent of
the HDD pool in this layout.

## Installation status

NixOS installation and UEFI bootloader installation completed successfully.
First boot was verified: encrypted SSD root and all six encrypted ZFS
datasets are mounted, all eight pool members are online with zero errors,
SMART monitoring is active, and no systemd services are failed. The backup snapshot is
`birdcage/secure/nfs/backup@keeton-ssd-copy-complete-2026-11-19`.
No passwords belong in this repository.
