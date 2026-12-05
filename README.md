# NixOS

Personal NixOS flake configuration for **toaster** and **microwave** (`x86_64-linux`), with Home Manager for **ham** (toaster) and **hamburgir** (microwave).

- **toaster** — older laptop: lightweight desktop + bluetooth, user `ham`, GRUB (no Secure Boot), and the `homesync` server on its HDD. Builds are offloaded to microwave.
- **microwave** — newer desktop (Ryzen 7 5700X + RX 7600): gaming/desktop, runs the `syncthing` server, no wifi/bluetooth, Windows dual-boot via Limine (Secure Boot).

This repo uses the modern Nix CLI (`nix` / flakes) and [nh](https://github.com/viperML/nh) for rebuilds.

## Dendritic layout

Every non-entry `.nix` file under `parts/`, `hosts/`, `users/`, and `modules/` is a top-level module picked up automatically by `import-tree` (paths containing `/_` are ignored). Modules self-register via the `dendritic` options defined in `parts/options.nix`:

- `config.dendritic.nixos.{common,toaster,microwave}`
- `config.dendritic.home.common` for reusable Home Manager modules
- `config.dendritic.home.desktops.<name>` for shared desktop configuration
- `config.dendritic.home.{hamburgir,ham}` for each user's selections and overrides

Hosts are assembled in `parts/hosts/*.nix` by composing the relevant groups.

### Home Manager features

Shared application modules live in `modules/home-manager/apps/`; enable apps and
override shared defaults in `users/<user>/`. Desktop fragments under
`modules/home-manager/desktop/` are available to both users and apply when the
corresponding desktop is enabled. Machine-specific display settings stay in the
user configuration.

For example, the AI feature enables OpenCode and its shared MCP configuration
by default. Antigravity and Cursor are independent opt-ins:

```nix
desktop.features.ai = {
  enable = true;
  # opencode.enable = false; # keep the feature but disable OpenCode
  antigravity-cli.enable = true;
  antigravity-ide.enable = true;
  cursor.enable = true; # unfree; requires the user's unfree package policy
};

# User-specific overrides still use the underlying Home Manager options:
programs.opencode.settings.mcp.servers.rea.disabled = true;
```

The feature's app switches may also be enabled individually without enabling
the whole feature. Existing `desktop.apps.<name>` switches remain available.
Both users now receive the shared OpenCode MCP defaults. `ham` no longer gets
Hyprland merely because the shared theme is enabled; enable
`desktop.apps.hyprland` explicitly if it is wanted.
`ham` also receives the shared Niri configuration. Home Manager will refuse to
replace an existing unmanaged `~/.config/niri/config.kdl` or
`~/.config/opencode/opencode.json` during activation; review and back up those
files before switching if they already exist.

Check the feature switches and shared overrides without switching generations:

```bash
nix eval --impure --file scripts/check-home-modules.nix
```

## Prerequisites

- Flakes and `nix-command` enabled (configured in `hosts/common/default.nix`)
- For editing secrets locally: age key at `~/.config/sops/age/keys.txt`

Optional dev shell (includes `sops`, `age`, `home-manager`, etc.):

```bash
nix develop
# or
nix-shell
```

## Installation

From the repo root, build the installer ISO with the interactive helper:

```bash
nix run .#build-iso -- /path/to/output-directory
```

Enter an OpenAI API key when prompted, or press Enter to build without one.
An interactive terminal is required. The helper supplies its own `age`, `sops`,
and Nix tools, and builds in a temporary local Nix store. The destination can
be a directory or a file to replace. Set `ISO_BUILD_TMPDIR` to choose where the
temporary build store is created; it needs enough space for the build.

**Security:** If supplied, the API key is recoverable from the ISO because it
contains both the age identity and encrypted key. Use a restricted or disposable
key, protect the image, and revoke the key when the image is no longer trusted.
The temporary build store is removed afterward, but deletion is not secure erasure.

Direct `nix build .#iso` builds an image without an API key.

Boot the resulting image, partition/format disks, then install from a checkout of this flake:

```bash
sudo nixos-install --flake .#toaster
# or
sudo nixos-install --flake .#microwave
```

Or install directly from GitHub without cloning first:

```bash
sudo nixos-install --flake github:h4m6urg1r/NixOS#toaster
sudo nixos-install --flake github:h4m6urg1r/NixOS#microwave
```

After install, reboot into the new system. Home Manager is applied separately (see below).

## Disk layout / labels

Partitions are generally referenced **by label** (`fileSystems`, swap), so device paths don't matter. Toaster's HomeSync disk is pinned by UUID to avoid selecting a different disk with the same label.

**toaster — SSD root and HDD data:**

| Mount | Label | FS |
|-------|-------|----|
| `/` | `NixOs` | ext4 |
| `/boot/efi` | `EFI` | vfat |
| `/mnt/other` | `other` (UUID `4545627b-bf85-4556-8d34-239e9301f743`) | ext4 |
| swap | `Swap` | swap |

The HDD's `games` and `Home` partitions are not mounted by the configuration.

**microwave — SSD (NVMe, `nvme0n1`) + its other disks:** (btrfs subvolumes for root/home)

| Mount | Label | FS |
|-------|-------|----|
| `/` + `/nix` | `root` | btrfs (`subvol=root`/`subvol=nix`) |
| `/home` | `home` | btrfs |
| `/boot/efi` | `EFI` | vfat |
| `/mnt/games` | `games` | ext4 |
| `/mnt/other` | `other` | ext4 |
| `/mnt/windows` | `Windows` | ntfs-3g |
| swap | `swap` | swap |

## Rebuild commands

**Preferred:** use `nh` (system flake path: `/home/ham/repo/NixOS` on toaster, `/home/hamburgir/repo/NixOS` on microwave). Clone the repo at that path, or pass the checkout path to `nh` explicitly.

From the repo root:

```bash
# NixOS system
nh os switch

# Home Manager (run as the corresponding user)
nh home switch --configuration ham       # toaster
nh home switch --configuration hamburgir # microwave
```

### Alternatives (nix3 / classic)

Equivalent commands if you prefer not to use `nh`:

```bash
# NixOS
sudo nixos-rebuild switch --flake .#toaster
sudo nixos-rebuild switch --flake .#microwave

# Home Manager
home-manager switch --flake .#hamburgir
home-manager switch --flake .#ham
```

On toaster, switch the NixOS configuration first, then apply `.#ham` as `ham`
(`sudo -iu ham` if needed). The system decrypts ham's private SSH key from
`secrets/hosts/toaster/ham/ssh/id_ed25519` with toaster's system age key and
exposes it at `/home/ham/.ssh/id_ed25519`; the matching public key is installed
at `/home/ham/.ssh/id_ed25519.pub`. If an older locally generated identity
exists, it is preserved as `id_ed25519.pre-sops` before the SOPS key is linked.
`ham` accepts microwave's `hamburgir` public key, and microwave's `hamburgir`
accepts ham's public key. Both users' login passwords and both root passwords
are managed as SOPS-encrypted hashes in `secrets/hosts/<host>/passwords/`.
They are applied on system activation; update the encrypted hash and rebuild
to change one persistently. Each host needs its system age key at
`/var/lib/sops-nix/key.txt` before activation.

Toaster runs HomeSync from `/mnt/other/homesync` as `ham`, using the existing
catalog and blobs. The disk is optional at boot, but HomeSync and its indexer
require it to be mounted. Its HTTP API has no authentication; only the trusted
LAN address `192.168.1.8:8787` is used for its listener. Anyone who can route
to that address can access and modify the catalog; update the bind address if
the DHCP lease changes. The NixOS user
`hamburgir` remains configured on microwave only. `ham` shares the declarative
theme, wallpaper, DMS, configured Neovim, tmux, zsh, Git profile and Pear
Desktop. TigerVNC's `vncviewer` is also installed for `ham`. Ham has its own
SOPS-managed private SSH key, not hamburgir's key or API tokens.

Other useful `nh` subcommands:

```bash
nh os boot      # apply at next boot
nh os test      # build and activate in a test environment
nh home build   # build without switching
```

Update flake inputs:

```bash
nix flake update
```

## Remote builds (toaster → microwave)

toaster offloads Nix builds to the faster microwave using Nix's distributed builds.

- `hosts/toaster/remote-builder.nix` declares microwave as an `ssh-ng` build machine and uses toaster's sops-managed SSH host key at `secrets/hosts/toaster/ssh/ssh_host_ed25519_key`.
- `hosts/microwave/remote-builder.nix` authorizes that key for `root` on microwave.

The private key is decrypted to `/run/secrets/hosts/toaster/ssh/ssh_host_ed25519_key` at activation. Subsequent builds can be scheduled on microwave via `speedFactor = 4`.

Verify from toaster:

```bash
cat /etc/nix/machines
sudo ssh -o StrictHostKeyChecking=accept-new \
  -i /run/secrets/hosts/toaster/ssh/ssh_host_ed25519_key root@192.168.1.110 true
nix build --max-jobs 0 .#<attr>   # force everything onto microwave
```

Toaster connects to microwave at its LAN IP, `192.168.1.110`. Update `hostName` in `hosts/toaster/remote-builder.nix` if that address changes. `publicHostKey` is microwave's host public key, base64-encoded; update it if microwave's host key changes:

```bash
sudo ssh-keygen -y -f /etc/ssh/ssh_host_ed25519_key | base64 -w0
```

## Secrets

Secrets are managed with [sops-nix](https://github.com/Mic92/sops-nix) and [sops](https://github.com/getsops/sops) using **age** keys defined in `.sops.yaml`.

| Path | Decrypted by | Runtime key |
|------|--------------|-------------|
| `secrets/hosts/...` | system + user | `/var/lib/sops-nix/key.txt` |
| `secrets/users/...` | user only | `~/.config/sops/age/keys.txt` |

Host secrets under `secrets/hosts/` are encrypted for both the system and user age keys so you can edit them locally. User secrets under `secrets/users/` are user-only.

### Adding a secret

1. **Create or edit the encrypted file** (from the dev shell):

   ```bash
   # User secret
   sops edit secrets/users/hamburgir/my_secret

   # Host secret
   sops edit secrets/hosts/toaster/my_service/credentials.json
   ```

   `sops` picks recipients from `.sops.yaml` based on the file path.

2. **Declare it in Nix**

   **User secret** — add to `users/hamburgir/sops.nix`:

   ```nix
   let
     mySecret = "users/hamburgir/my_secret";
   in {
     sops.secrets.${mySecret} = {
       sopsFile = ../../secrets/users/hamburgir/my_secret;
       format = "binary"; # omit for JSON/YAML key lookup
     };

     # Optional: inject into a generated config
     sops.templates."my-config".content = ''
       token = ${config.sops.placeholder.${mySecret}}
     '';
   }
   ```

   **Host secret** — add to a host module (e.g. `hosts/toaster/homesync.nix`):

   ```nix
   let
     secretName = "hosts/toaster/my_service/credentials.json";
   in {
     sops.secrets.${secretName} = {
       sopsFile = ../../secrets/hosts/toaster/my_service/credentials.json;
       format = "binary";
       owner = "hamburgir";
       group = "users";
       mode = "0600";
     };
   }
   ```

3. **Apply**

   ```bash
   nh home switch   # user secrets
   nh os switch     # host secrets
   ```

   Decrypted secrets are available at runtime via `config.sops.secrets.<name>.path` or `config.sops.placeholder.<name>` in templates.

### Existing examples

- **User secret + nix access token template:** `users/hamburgir/sops.nix` (`github_token`)
- **Host secret + systemd seeding:** `hosts/toaster/homesync.nix` (`kdbx_secrets.json`)

## Flake outputs

| Output | Description |
|--------|-------------|
| `nixosConfigurations.toaster` | Laptop (HomeSync on HDD, lightweight desktop, bluetooth, GRUB) |
| `nixosConfigurations.microwave` | Desktop (SSD, gaming/desktop, syncthing server, Limine + Secure Boot) |
| `nixosConfigurations.iso` | Installer/recovery ISO |
| `homeConfigurations.hamburgir` | Home Manager config |
| `homeConfigurations.ham` | Toaster Home Manager config |
| `packages.x86_64-linux.iso` | ISO image derivation (without an API key by default) |
| `apps.x86_64-linux.build-iso` | Interactive ISO build helper |

## Microwave first-boot notes

- **Windows dual boot:** Limine chainloads `boot()/EFI/Microsoft/Boot/bootmgfw.efi`; install Windows to the partition labeled `Windows` (mounted at `/mnt/windows`).
- **Secure Boot:** the Limine module signs with `sbctl`. On first boot:
  1. `sbctl create-keys`
  2. reset Secure Boot to "setup mode" in the BIOS, then `sbctl enroll-keys -m -f`
  3. rebuild with `boot.loader.limine.secureBoot.enable` set, then enable Secure Boot in the BIOS.
