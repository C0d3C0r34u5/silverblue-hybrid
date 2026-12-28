# silverblue-hybrid

Custom Fedora Silverblue hybrid image built with
[BlueBuild](https://blue-build.org/) from the official Fedora Silverblue 45
base image.

- **Base image:** `quay.io/fedora-ostree-desktops/silverblue:45`
- **Published image:** `ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest`
- **Builds:** GitHub Actions on push to `main`, daily at 06:00 UTC, and manual dispatch
- **Signing:** cosign (public key: [`cosign.pub`](cosign.pub))

`overlay.yaml` is the single source of truth for the image customisations.
`scripts/generate_recipe.py` turns it into `recipes/recipe.yml` for BlueBuild,
and `scripts/overlay` edits `overlay.yaml` from the command line, regenerates
the recipe, commits, and pushes so GitHub Actions rebuilds the image.

## Quick start

```bash
cd ~/Projects/silverblue-hybrid

# Search Fedora repos + Flathub for an app/package
./scripts/overlay search calculator
./scripts/overlay search flatpak calendar
./scripts/overlay dnf search neovim

# Add / remove RPM packages (system)
./scripts/overlay install system htop neovim
./scripts/overlay remove system gnome-tour
./scripts/overlay dnf install jq              # same as install system
./scripts/overlay dnf remove yelp             # same as remove system

# Add / remove Flathub apps (system-wide)
./scripts/overlay install flatpak org.mozilla.firefox com.github.tchx84.Flatseal
./scripts/overlay remove flatpak org.gnome.Eog
./scripts/overlay flatpak install org.gnome.Weather   # same as install flatpak
./scripts/overlay flatpak remove org.gnome.Eog        # same as remove flatpak

# Add a COPR repository
./scripts/overlay install copr atim/starship

# Copy files into the image root (files/system/... -> /...)
./scripts/overlay install file ./my.conf /etc/skel/.config/my.conf
./scripts/overlay remove file /etc/skel/.config/my.conf

# Add a build-time script (files/scripts/<name>)
./scripts/overlay install script ./setup.sh
./scripts/overlay remove script setup.sh

# Inspect / sync / push
./scripts/overlay list
./scripts/overlay status
./scripts/overlay show
./scripts/overlay sync
./scripts/overlay push "message"
```

`overlay` is also installed at `~/.local/bin/overlay` so it can be run from
anywhere. Aliases: `add` = `install`, `uninstall`/`rm` = `remove`,
`ls` = `list`, `cat` = `show`.

Every mutating command (`install` / `remove`) does all of this automatically:

1. edits `overlay.yaml`
2. regenerates `recipes/recipe.yml`
3. `git add -A` + commits with a descriptive message
4. `git push origin HEAD`

The push triggers the **bluebuild** GitHub Actions workflow, which builds and
signs the image and pushes it to GHCR. Use `--no-push` to batch changes
locally and `./scripts/overlay push` when ready, or `--dry-run` to preview.

Quick reference:

| Command | Effect |
|---|---|
| `overlay search <text>` | Search Fedora RPM repos and Flathub |
| `overlay search rpm <text>` / `overlay dnf search <text>` | Search Fedora RPMs only |
| `overlay search flatpak <text>` / `overlay flatpak search <text>` | Search Flathub only |
| `overlay install system <pkg...>` / `overlay dnf install <pkg...>` | Add RPM(s) to `packages.install` |
| `overlay remove system <pkg...>` / `overlay dnf remove <pkg...>` | Add RPM(s) to `packages.remove` |
| `overlay install flatpak <id...>` / `overlay flatpak install <id...>` | Add Flatpak(s) to `flatpaks.install` |
| `overlay remove flatpak <id...>` / `overlay flatpak remove <id...>` | Add Flatpak(s) to `flatpaks.remove` |
| `overlay list` / `overlay status` | Show current overlay and latest build |
| `overlay push "message"` | Commit and push pending changes |

## `overlay.yaml` schema

```yaml
version: 1

image:
  name: silverblue-hybrid
  description: Custom Fedora Silverblue hybrid image

base:
  image: quay.io/fedora-ostree-desktops/silverblue
  version: '45'

packages:
  install: []   # RPM packages added with dnf
  remove: []    # RPM packages removed from the base image
  copr: []      # COPR repos, e.g. atim/starship
  repos: []     # extra repo files (URL or files/dnf/*.repo)

flatpaks:
  install: []   # system Flathub app IDs to install
  remove: []    # system Flatpak app IDs to remove

files:
  - source: system      # files/system/* is copied to / in the image
    destination: /

scripts: []     # build-time scripts from files/scripts/<name>
```

Generated recipe modules:

| overlay.yaml | BlueBuild module |
|---|---|
| `files` | `files` |
| `scripts` | `script` |
| `packages` | `dnf` (install/remove/repos) |
| `flatpaks` | `default-flatpaks@v1` (system scope, Flathub, install + remove) |
| always | `signing` (installs cosign verification policy) |

The workflow also regenerates `recipes/recipe.yml` from `overlay.yaml` before
building, so editing `overlay.yaml` directly in the GitHub web UI works too.

## Installing / updating on Fedora Silverblue

Install stock Fedora Silverblue 45, then run the helper script (twice, with a
reboot in between):

```bash
git clone https://github.com/C0d3C0r34u5/silverblue-hybrid.git
cd silverblue-hybrid
./scripts/switch-to-hybrid.sh
```

Pass 1 stages an unsigned switch to the image (which installs the cosign
signing policy); reboot, run the script again; pass 2 stages the switch with
`--enforce-container-sigpolicy`; reboot. The script records completion in
`/var/lib/silverblue-hybrid/signed` and detects the custom image via
`/etc/silverblue-hybrid`.

Or do the same manually:

```bash
sudo bootc switch ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest
sudo systemctl reboot
sudo bootc switch --enforce-container-sigpolicy ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest
sudo systemctl reboot
```

After pushing an overlay change and waiting for the GitHub Actions build to
finish, apply the update:

```bash
sudo bootc upgrade
sudo systemctl reboot
```

Verify the image signature:

```bash
cosign verify --key cosign.pub ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest
```

## Test VM (KVM / virt-manager)

A libvirt test VM can be generated from the published image without
installing stock Silverblue first:

```bash
# 1. Convert the OCI image to a qcow2 disk with bootc-image-builder
#    (uses rootful podman, output: vm/output/qcow2/disk.qcow2)
./scripts/build-vm.sh

# 2. Create the libvirt VM (qemu:///system) from the qcow2
./scripts/create-vm.sh          # defines and leaves it stopped
START=1 ./scripts/create-vm.sh  # or start it immediately

# 3. Start / open the console
virsh -c qemu:///system start silverblue-hybrid
virt-viewer -c qemu:///system silverblue-hybrid
```

VM login: `brett` / `silverblue` (set in `vm/config.toml`; change it before
using the disk outside local testing). Defaults: 4 GiB RAM, 4 vCPUs, UEFI,
virtio disk/network, SPICE display.

`build-vm.sh` requires `bootc-image-builder` and pulls the image with rootful
podman. `vm/output/` and `*.qcow2` are gitignored. The VM has the default
libvirt network; it can run `sudo bootc upgrade` to test new GitHub builds.

## Signing

The image is signed with cosign by the BlueBuild GitHub Action. The public
key is committed as `cosign.pub`; the unencrypted private key is stored in the
GitHub repository secret **`SIGNING_SECRET`**.

`cosign.key` in the repo root is gitignored — **keep a secure backup of it**.
If it is lost, generate a new keypair, update the secret, commit the new
`cosign.pub`, and re-run the unsigned switch once to install the new policy.

## Repository layout

```
overlay.yaml                     # source of truth for customisations
recipes/recipe.yml               # generated BlueBuild recipe (committed)
scripts/overlay                  # CLI to edit overlay.yaml, commit and push
scripts/generate_recipe.py       # overlay.yaml -> recipes/recipe.yml
files/system/                    # files copied to / in the image
files/scripts/                   # build-time scripts
vm/config.toml                   # bootc-image-builder VM user/password config
scripts/build-vm.sh              # OCI image -> qcow2 via bootc-image-builder
scripts/create-vm.sh             # define/start the libvirt test VM
cosign.pub                       # cosign public verification key
.github/workflows/build.yml      # BlueBuild GitHub Actions workflow
```

## Notes

- `flatpaks.remove` uses the `default-flatpaks@v1` module because v2 no longer
  supports a system remove list. It also switches the base Fedora Flatpak
  remote to Flathub on boot.
- Config files copied into `files/system/` are baked into the image at `/`.
  User-specific runtime configs belong under `/etc/skel/` or a script.
- Changes to `overlay.yaml`, `files/**`, `scripts/generate_recipe.py` or the
  workflow trigger a rebuild; documentation-only commits do not.
