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

# Add / remove RPM packages
./scripts/overlay add rpm htop neovim
./scripts/overlay remove rpm gnome-maps gnome-weather firefox

# Add / remove Flathub apps (system-wide)
./scripts/overlay add flatpak org.mozilla.firefox com.github.tchx84.Flatseal
./scripts/overlay remove flatpak org.gnome.Eog

# Add a COPR repository
./scripts/overlay add copr atim/starship

# Add files copied into the image root (files/system/... -> /...)
./scripts/overlay add file ./my.conf /etc/skel/.config/my.conf

# Add a build-time script (files/scripts/<name>)
./scripts/overlay add script ./setup.sh

# Inspect / sync / push
./scripts/overlay list
./scripts/overlay status
./scripts/overlay show
./scripts/overlay sync
./scripts/overlay push "message"
```

`overlay` is also installed at `~/.local/bin/overlay` so it can be run from
anywhere.

Every mutating command (`add` / `remove`) does all of this automatically:

1. edits `overlay.yaml`
2. regenerates `recipes/recipe.yml`
3. `git add -A` + commits with a descriptive message
4. `git push origin HEAD`

The push triggers the **bluebuild** GitHub Actions workflow, which builds and
signs the image and pushes it to GHCR. Use `--no-push` to batch changes
locally and `./scripts/overlay push` when ready, or `--dry-run` to preview.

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

First switch to the image (unsigned once so the signing policy from the image
is installed):

```bash
sudo bootc switch ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest
sudo systemctl reboot
```

Then switch to signature-enforced mode:

```bash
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
