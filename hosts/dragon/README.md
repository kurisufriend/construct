<!-- BEGIN GENERATED model=gpt-6.3-astra@low source=user-supplied -->
# Recover dragon

## Remote unlock

```sh
ssh -t -p 2222 root@SERVER_IP systemd-tty-ask-password-agent --watch
```

## SSD replacement

Avoid `install-tools/disksetup`. It assigns incompatible partition labels.
Use the labels in [override.nix](override.nix).

Generate a dedicated host key before building the initrd. The unencrypted
boot image exposes the private key. Record its fingerprint off-host.

```sh
sudo install -d -m 0700 /mnt/etc/secrets/initrd
sudo ssh-keygen -t ed25519 -N '' -f /mnt/etc/secrets/initrd/ssh_host_ed25519_key
```
<!-- END GENERATED -->
