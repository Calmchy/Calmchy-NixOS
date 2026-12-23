# Calmchy-NixOS Config

NixOS flake config with a CachyOS (BORE) kernel. Use the `dev` branch.

| User | Used for | Desktop Environment | Window Manager | Shell |
|---|---|---|---|---|
| `manatad` | School & development | XFCE | Umbriel & DriftWM | Noctalia |
| `chyril` | Gaming | LXQt | | |
| `calmchy` | Testing | | Umbriel & DriftWM | Noctalia |

## Fresh install

### 1. Run the NixOS graphical installer
- Boot the installer in **UEFI** mode (this config uses systemd-boot).
- At the desktop step, choose **No desktop** (terminal only).
- Create the user **`manatad`**. Other usernames are not in this config.
- Reboot, log in, and connect to the internet (`nmtui` for Wi-Fi).

### 2. Clone the repo
The path must be `/home/shared/Calmchy-NixOS`. The scripts and aliases expect it.

```bash
sudo mkdir -p /home/shared
sudo chown "$USER" /home/shared
nix-shell -p git
git clone -b dev https://github.com/Calmchy/Calmchy-NixOS /home/shared/Calmchy-NixOS
cd /home/shared/Calmchy-NixOS
git config core.filemode false   # the config changes file permissions; ignore that in git
```

### 3. Use this machine's hardware config
**Do not skip.** The file in the repo has the disk UUIDs of an older install.
The wrong UUIDs can leave the system unable to boot.

```bash
nixos-generate-config --show-hardware-config > hosts/hardware-configuration.nix
```

This config also assumes an AMD GPU (`hosts/configuration.nix`).

### 4. First build
```bash
bash rebuild.sh
```

Use `rebuild.sh` for the first build, not `setup.sh`. A fresh system does not know
the CachyOS binary cache yet, so `setup.sh` would compile the kernel.
`rebuild.sh` adds the cache and stops if the kernel is not in it.
Some other packages may still build locally.

### 5. Set passwords and reboot
```bash
sudo passwd chyril
sudo passwd calmchy
reboot
```

## Daily use

| Command | What it does |
|---|---|
| `nixEdit` | Open this config in VSCodium |
| `nixUpdate` | Rebuild from the local files |
| `update` | `git pull origin dev`, then rebuild |
| `nixKernelUpdate` | Update the CachyOS kernel (see below) |
| `nixClean7D` | Delete generations older than 7 days |
| `nixClean` | Delete all old generations |

## Update the CachyOS kernel (no compiling)

```bash
nixKernelUpdate
```

It updates `nix-cachyos-kernel` in `flake.lock`, checks that the new kernel is in
the binary cache, then rebuilds.

**If it says `NOT in cache`**, undo the lock change and try again later:

```bash
cd /home/shared/Calmchy-NixOS
git restore flake.lock
```

Do not run `nixUpdate` or `update` before restoring. They skip the cache check.

After a successful update, reboot and check:

```bash
uname -r
```

If everything works, save it:

```bash
cd /home/shared/Calmchy-NixOS
git add flake.lock
git commit -m "update cachyos kernel"
git push origin dev
```

If something breaks, choose the previous generation in the boot menu.
Do this before running `nixClean`, which deletes old generations.

## Notes
- `nix flake update` with no input name updates **everything**, not just the kernel.
- Do not add `inputs.nixpkgs.follows` to `nix-cachyos-kernel` in `flake.nix`. It breaks the binary cache.