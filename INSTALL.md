# Installing with a ZFS root

Add the hostname to hosts.nix and set its install-to disk. New inventory entries default to ZFS with passphrase encryption and UEFI. Set swap to "hibernate" for a separate encrypted resume device. Existing ext4 installations select ext4 explicitly.

Create hosts/HOST/configuration.nix with the desired roles and networking.hostName. Generate the hardware module on the target with `nixos-generate-config --show-hardware-config --no-filesystems > hosts/HOST/hardware-configuration.nix` and import it. Stage new files with Git so the flake sees them. The flake adds the ZFS root module automatically.

From a ZFS-capable NixOS installer, run these commands from the checkout as root, substituting the inventory name for HOST.

1. Run `./install-tools/disksetup`. Check the disk path before confirming the erase and enter the disk passphrase locally. The script mounts the new root at /mnt, the Nix dataset at /mnt/nix, the state dataset at /mnt/state and the boot partition at /mnt/boot.
2. For TPM hosts, run `./install-tools/enroll-tpm`.
3. Run `./install-tools/stage-disk` to copy the checkout (including local changes) and stage shared secrets. Use --skip-secrets for a host such as khepri that enrolls Tailscale interactively.
4. Run `nixos-install --flake /mnt/state/construct#HOST`. The tracked host configuration supplies the mounts and boot loader.
5. After installation, unmount the target filesystems and export the pool before restarting.

## Snapshots and replication

The pool takes its name from the host. HOST/root and HOST/state have automatic snapshots enabled. HOST/nix holds the store, database and profiles on a persistent dataset with automatic snapshots disabled. A recursive snapshot of the entire pool still includes HOST/nix.

Replicate HOST/state to back up the repository, home directories and staged secrets. Substitute the source hostname, SSH destination and receiving dataset in the commands below. Create the destination parent on the NAS beforehand. The first receive creates the leaf dataset.

```sh
zfs snapshot HOST/state@first
zfs send HOST/state@first | ssh NAS zfs receive -u BACKUPPOOL/HOST-state

zfs snapshot HOST/state@next
zfs send -i HOST/state@first HOST/state@next | ssh NAS zfs receive -u BACKUPPOOL/HOST-state
```

Retain the common base snapshot on both machines until the next receive succeeds. LUKS protects the source disk. Configure encryption on the receiving dataset's parent if required.

For an existing ZFS installation where /nix is still on root, migrate it offline before switching to this module. Copy the entire /nix tree, preserving ownership, hard links and extended attributes. Verify the copy, mount the new dataset at /nix and install the updated boot generation. Older root snapshots retain their historical copies of /nix.
