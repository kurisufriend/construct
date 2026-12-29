<!-- BEGIN GENERATED model=gpt-6.3-astra@low source=user-supplied -->
# Install a new ZFS root

**`disksetup` erases the target disk.** If `/nix` still lives on the root
dataset, migrate it offline before enabling the [root module](roles/zfs-root.nix).

Register the host in [hosts.nix](hosts.nix). From the installer on the
target, run `./install-tools/generate-config` once for a new host.
Review the [accounts and keys](roles/users.nix) and the installer-derived
state version before staging the new files.

```sh
git add hosts.nix hosts/HOST
./install-tools/disksetup
```

For TPM hosts, run `./install-tools/enroll-tpm` before `stage-disk`.
To omit shared secrets, pass `--skip-secrets` to `stage-disk`.

```sh
./install-tools/stage-disk
nixos-install --flake /mnt/state/construct#HOST
```

Unmount the target filesystems and export the pool before restarting.
<!-- END GENERATED -->
