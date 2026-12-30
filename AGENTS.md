# AGENTS.md — silverblue-hybrid handoff / context

This file records the state of the project, decisions, workflows, and recovery
steps so work can continue after the host laptop is reinstalled.
Keep it updated when meaningful changes are made.

## Project overview

- **Repo:** public `https://github.com/C0d3C0r34u5/silverblue-hybrid`
- **Local dev path:** `~/Projects/silverblue-hybrid` (re-clone after reinstall)
- **Owner GitHub account:** `C0d3C0r34u5`
- **Base image:** `quay.io/fedora-ostree-desktops/silverblue:45`
- **Published image:** `ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest`
- **Build system:** BlueBuild GitHub Action (`blue-build/github-action@v1.13`)
- **Signing:** cosign; public key committed as `cosign.pub`
- **Source of truth:** `overlay.yaml`
- **Generated file:** `recipes/recipe.yml` (do not hand-edit; regenerate)
- **Latest verified state at handoff:** see `git log --oneline -5` and GitHub
  Actions. Most recent changes: Bitwarden Flatpak removed (user will use the
  browser extension instead); Homebrew added via the BlueBuild `brew` module;
  verified in the rebuilt test VM (`brew --version` works after first boot).

## How the build pipeline works

`.github/workflows/build.yml` runs on:

- `push` to `main` touching `overlay.yaml`, `recipes/**`, `files/**`,
  `scripts/generate_recipe.py`, or `.github/workflows/build.yml`
- `pull_request`
- daily schedule `cron: "00 06 * * *"` (UTC; rebuilds from current base image
  and repos to pick up updates)
- manual `workflow_dispatch`

The workflow first runs `python3 scripts/generate_recipe.py`, then builds,
signs, and pushes `:latest` and `:45` tags via BlueBuild.

Important notes:

- Documentation-only commits (including `AGENTS.md`) do **not** trigger a
  rebuild because of the path filters.
- The workflow does not check upstream GitHub releases; it rebuilds the image
  and lets the resulting digest change when base/packages update.
- GitHub may delay scheduled runs; scheduled workflows on public repos are
  disabled after 60 days of repository inactivity (push a commit or manually
  run the workflow to re-enable).
- Installed systems do not auto-update unless the bootc update timer is
  enabled; they pull new digests with `bootc upgrade`.

## Reinstall recovery checklist (for the laptop)

The user's laptop is the only machine and is being switched to this image.
After reinstalling/re-imaging, do the following:

1. **Restore signing key backup (only if needed for secret rotation or a new
   pipeline).** `cosign.key` is intentionally not in the repo. The encrypted
   backup is stored with the user (GPG-encrypted copy on Google Drive and/or
   USB; passphrase in Bitwarden). To restore:
   ```bash
   # If downloaded as silverblue-hybrid-cosign.key.gpg / cosign.key.gpg:
   gpg -d ~/silverblue-hybrid-cosign.key.gpg > ~/Projects/silverblue-hybrid/cosign.key
   chmod 600 ~/Projects/silverblue-hybrid/cosign.key
   ```
   Verify it matches before using:
   ```bash
   sha256sum cosign.key
   # Restore/update the GitHub Actions secret from the key file:
   gh secret set SIGNING_SECRET --repo C0d3C0r34u5/silverblue-hybrid < cosign.key
   ```
   `cosign.pub` is public and already committed; no backup needed (a copy in
   Drive is fine).

   If the GitHub secret `SIGNING_SECRET` still exists, Actions keeps signing
   even without the local key. Only losing both the local key and the GitHub
   secret requires generating a new keypair, updating `SIGNING_SECRET`,
   committing the new `cosign.pub`, and re-running the unsigned switch on
   installed systems.

2. **Clone the repo and restore the `overlay` convenience symlink:**
   ```bash
   mkdir -p ~/Projects ~/.local/bin
   git clone https://github.com/C0d3C0r34u5/silverblue-hybrid.git ~/Projects/silverblue-hybrid
   ln -sf ~/Projects/silverblue-hybrid/scripts/overlay ~/.local/bin/overlay
   ```
   Set local git identity if needed:
   ```bash
   cd ~/Projects/silverblue-hybrid
   git config user.name "C0d3C0r34u5"
   git config user.email "328721985+C0d3C0r34u5@users.noreply.github.com"
   ```
   Authenticate `gh` (`gh auth login`) if pushing/running workflows.

3. **Initial switch after installing stock Fedora Silverblue 45.** Copy/run
   `scripts/switch-to-hybrid.sh` (from the repo, Drive, or USB; script is
   public):
   ```bash
   chmod +x scripts/switch-to-hybrid.sh
   ./scripts/switch-to-hybrid.sh
   ```
   Run it **twice with a reboot in between**:
   - Pass 1 (stock Silverblue): stages unsigned switch to the image; reboot.
     The image installs the cosign verification policy.
   - Pass 2 (now running hybrid image): stages
     `bootc switch --enforce-container-sigpolicy`; writes
     `/var/lib/silverblue-hybrid/signed`; reboot.
   Marker `/etc/silverblue-hybrid` identifies the hybrid image. Manual
   equivalent:
   ```bash
   sudo bootc switch ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest
   sudo systemctl reboot
   sudo bootc switch --enforce-container-sigpolicy ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest
   sudo systemctl reboot
   ```

4. **After switching, no repo is needed on the installed laptop.** Updates:
   ```bash
   sudo bootc upgrade --check   # check only
   sudo bootc upgrade           # download/stage; applies on reboot
   sudo bootc upgrade --apply   # stage + reboot automatically
   sudo bootc status            # booted/staged deployments
   sudo bootc rollback          # revert on next boot
   ```
   Flatpaks update separately via GNOME Software or `flatpak update`.

5. **LazyVim note:** LazyVim config is installed in `/etc/skel/.config/nvim`.
   On a freshly created user it appears automatically; if the laptop user
   already existed before switching, copy it manually if desired:
   ```bash
   [ -d ~/.config/nvim ] || cp -a /etc/skel/.config/nvim ~/.config/
   ```
   Prompt/eza are system-wide under `/etc/profile.d/`, and theming is
   system-wide/systemd-user, so they apply to existing users too.

6. **Dev/test VM on the new system (optional):** requires `podman`,
   `bootc-image-builder` (pulled via `quay.io/centos-bootc/bootc-image-builder`),
   libvirt/QEMU, `virt-install`, `virt-viewer`, and rootful podman access.
   The old host also had a no-prompt polkit rule; optional recreate:
   ```js
   // /etc/polkit-1/rules.d/49-brett-allow-pkexec.rules
   polkit.addRule(function(action, subject) {
       if (action.id == "org.freedesktop.policykit.exec" && subject.user == "brett") {
           return polkit.Result.YES;
       }
   });
   ```

## Updating the authoring workflow

`overlay.yaml` is the source of truth. Either just `./scripts/overlay ...` or
edit `overlay.yaml` directly and run `./scripts/overlay sync` (or
`python3 scripts/generate_recipe.py`).

`scripts/overlay` currently supports:

```bash
overlay search <text>                 # Fedora RPMs + Flathub
overlay search rpm <text>             # or: overlay dnf search
overlay search flatpak <text>         # or: overlay flatpak search
overlay install system <pkg...>       # add RPMs to packages.install
overlay remove system <pkg...>        # add RPMs to packages.remove
overlay install flatpak <id...>       # add system Flatpaks
overlay remove flatpak <id...>        # add system Flatpaks to remove list
overlay install copr <owner/repo>
overlay install file <src> <dest>
overlay remove file <dest>
overlay install script <script.sh>    # copies into files/scripts/
overlay remove script <script.sh>
overlay list | show | status | sync
overlay push "message"
```

Mutating commands edit `overlay.yaml`, regenerate `recipes/recipe.yml`,
commit, and push unless `--no-push`; `--dry-run` previews.

### Full `overlay.yaml` schema (as understood by `generate_recipe.py`)

```yaml
version: 1
image:
  name: silverblue-hybrid
  description: ...
base:
  image: quay.io/fedora-ostree-desktops/silverblue
  version: '45'
packages:
  install: []        # RPM packages
  remove: []         # RPM packages removed from base
  copr: []           # COPR repos, e.g. scottames/ghostty
  nonfree: rpmfusion # enables RPM Fusion free + nonfree via BlueBuild
  repos_enable: []   # enable preinstalled dnf repos by repo ID
  allow_erasing: true # dnf install --allowerasing (needed for RPM Fusion swaps)
  repos: []          # extra repo files: URL or files/dnf/<name>.repo
flatpaks:
  install: []        # system Flathub app IDs
  remove: []         # system Flatpak app IDs (uses default-flatpaks@v1)
brew:                # BlueBuild brew (Homebrew/Linuxbrew) module
  auto-update: false # systemd brew-update.timer (default true in module)
  auto-upgrade: false # systemd brew-upgrade.timer (default true in module)
  brew-analytics: false # set HOMEBREW_NO_ANALYTICS=1
  nofile-limits: true # raise nofile limits for heavy brew packages
  # other module options: update-interval, update-wait-after-boot,
  # upgrade-interval, upgrade-wait-after-boot, direct-pull, installer-commit
files:
  - source: system   # files/system/** copied to / in image
    destination: /
scripts: []          # build scripts executed from files/scripts/<name>
gschema_overrides: [] # file names under files/gschema-overrides/
systemd:
  user:
    enabled: []      # enabled user units (e.g. theme-sync.service)
  system:
    enabled: []      # supported by generator if needed
```

Generator modules: `files`, `script`, `dnf`, `brew`, `default-flatpaks@v1`
(system scope/Flathub), `systemd`, `gschema-overrides`, and `signing` (always,
installs cosign policy). Note `default-flatpaks@v1` is used because v2 lacks a
system remove list; system Flatpaks are installed on first boot by
`system-flatpak-setup.timer` (`OnBootSec=30`) from
`/usr/share/bluebuild/default-flatpaks/system/install`.

Homebrew (`brew` module): at build time the module installs the Brew tarball
under `/usr/share/homebrew/` and writes systemd units/tmpfiles/profile
integration; at first boot `brew-setup.service` extracts it to
`/var/home/linuxbrew/.linuxbrew` (visible as `/home/linuxbrew/.linuxbrew`)
owned by UID/GID 1000. `/etc/profile.d/brew.sh` runs `brew shellenv` only for
interactive non-root shells (to avoid PATH conflicts with system tools).
`auto-update`/`auto-upgrade` timers are disabled in this image (run
`brew update && brew upgrade` manually); analytics disabled; `nofile-limits`
enabled; `zstd` is in packages.install as the module dependency. Verify with
`/home/linuxbrew/.linuxbrew/bin/brew --version` or a new interactive shell
`brew --version`.

## Current image contents / customizations

### RPM packages added (`packages.install`)

- Dev/CLI: `neovim` (LazyVim config in `/etc/skel/.config/nvim`),
  `gh`, `distrobox`, `ripgrep`, `fd-find`, `gcc`, `make`, `git`, `eza`,
  `ghostty` (from COPR `scottames/ghostty`).
  - OpenCode CLI installed by `files/scripts/install-opencode.sh` to
    `/usr/bin/opencode` (not `/usr/local`, which maps to non-committed
    `/var/usrlocal` on Silverblue).
  - `eza` is kept; Ghostty does not replace it. `/etc/profile.d/99-eza.sh`
    unaliases Fedora's `ls/ll/la` aliases first (otherwise bash function
    syntax fails) and defines functions using `--icons=always`.
  - `/etc/profile.d/20-prompt.sh` adds a two-line Nerd Font prompt.
  - Hack Nerd Font was intentionally removed; Ghostty embeds JetBrains Mono
    and Nerd Font symbol fallbacks. Do not re-add Hack fonts.
  - `ptyxis` was removed in favor of Ghostty; do not re-add.
- GNOME apps (all requested as RPMs, not Flatpaks):
  `gnome-calculator`, `gnome-calendar`, `gnome-weather`, `gnome-clocks`,
  `gnome-contacts`, `simple-scan` (Document Scanner), `mediawriter`
  (Fedora Media Writer), `papers` (GNOME Papers), `loupe` (Image Viewer),
  `showtime` (GNOME Video Player).
- LibreOffice subset: `libreoffice-writer`, `libreoffice-calc`,
  `libreoffice-impress`. Do **not** install the `libreoffice` meta-package
  (pulls Draw/Base/Math). Verified Draw/Base/Math are not installed;
  `libreoffice-ure` pulls headless Java.
- Tweaks/extensions/theming RPMs: `gnome-tweaks`, `adw-gtk3-theme`,
  `gnome-shell-extension-appindicator` (KStatusNotifierItem/AppIndicator),
  `gnome-shell-extension-dash-to-dock`, `gnome-shell-extension-caffeine`,
  `gnome-shell-extension-gsconnect`, `gnome-shell-extension-user-theme`,
  `qt5-qtbase-gui`, `qt5-qtwayland`, `qadwaitadecorations-qt5`
  (Qt6 equivalents already in base).
- Multimedia/AMD VA-API (RPM Fusion): `ffmpeg` (full build; replaces
  `ffmpeg-free` + `libav*-free` via allow-erasing),
  `mesa-va-drivers-freeworld.x86_64`,
  `mesa-vulkan-drivers-freeworld.x86_64` (replaces `mesa-vulkan-drivers`),
  `gstreamer1-plugins-bad-freeworld`, `gstreamer1-plugins-ugly`,
  `gstreamer1-vaapi.x86_64`, `gstreamer1-plugin-openh264`,
  `mozilla-openh264`, `libheif-freeworld`, `libva-utils`, `vulkan-tools`.

### RPMs removed (`packages.remove`)

`yelp`, `gnome-tour`, `gnome-system-monitor`, `ptyxis`.

### Repositories

- RPM Fusion Free + Nonfree via `packages.nonfree: rpmfusion`.
- `fedora-cisco-openh264` enabled via `packages.repos_enable`.
- COPR `scottames/ghostty` for Ghostty.
- `google-chrome` repo is **disabled** in the image; we no longer install
  Google Chrome as an RPM. (Fedora 45 base ships a disabled
  `/usr/share/dnf5/repos.d/google-chrome.repo`; do not add a duplicate repo
  file with the same ID or BlueBuild dnf will fail.)

### System Flatpaks (`flatpaks.install`)

- `net.nokyan.Resources` — chosen to replace Mission Center
  (`io.missioncenter.MissionCenter` removed); supports AMD Ryzen AI NPU
  monitoring.
- `com.google.Chrome` — official Google Flatpak; replaced the RPM Chrome
  install. `google-chrome-stable` is not installed.
- `com.mattjakeman.ExtensionManager`

Bitwarden (`com.bitwarden.desktop`) was removed from the image at the user's
request because the Flatpak was not working well for them; they plan to use
the Bitwarden browser extension instead. Do not re-add it unless asked.

### AMD / laptop hardware decision

User laptop: **Ryzen AI 9 365 / Radeon 880M (RDNA 3.5, Strix Point)**.
- Keep Fedora's open-source stack: in-kernel `amdgpu` + Fedora Mesa (radeonsi
  / RADV), current kernel/firmware. Do **not** install AMDGPU-PRO or RPM
  Fusion GPU drivers for this iGPU.
- RPM Fusion Mesa freeworld packages here are for hardware video
  acceleration (VA-API/Vulkan video), not a different display driver.
- Hardware test commands on the laptop: `vainfo`, `vulkaninfo --summary`.
- `mesa-vdpau-drivers-freeworld` was not available for F45; `libdvdcss`
  requires rpmfusion-tainted (not enabled). Add only if requested.

### Theming stack

- `files/scripts/install-themes.sh` downloads pinned commits of:
  - MoreWaita icons (`somepaulo/MoreWaita` commit
    `4cc08e84c77a3ebc5c20026282df93f67b5b44df`)
  - Adwaita Colors (`dpejoh/Adwaita-Colors` commit
    `7d838af258da4ca05040760301d05140aa858145`)
  and installs `/usr/share/icons/MoreWaita` + `/usr/share/icons/Adwaita-*`,
  editing inheritance to MoreWaita + Adwaita.
- `files/system/usr/libexec/theme-sync` (copied from host
  `~/.local/bin/theme-sync`) watches wallpaper + color-scheme and sets GNOME
  accent color / Adwaita folder icon theme (`Adwaita-<accent>`), light/dark
  GTK/libadwaita, and Flatpak Qt style. Enabled for all users via
  `files/systemd/user/theme-sync.service` and `systemd.user.enabled`.
- Qt env: `QT_QPA_PLATFORMTHEME=gtk3`,
  `QT_WAYLAND_DECORATION=qadwaitadecorations` in
  `/etc/environment.d/90-theme-sync.conf`, `/etc/profile.d/90-qt-theme.sh`,
  and `/etc/flatpak/overrides/global`.
- Flatpak light/dark: `theme-sync` writes a user Flatpak override:
  `GTK_THEME=Adwaita:dark` (dark) / `GTK_THEME=Adwaita` (light) — GTK's
  built-in Adwaita variant, works inside sandboxes without
  `org.gtk.Gtk3theme.*` runtime extensions — plus
  `QT_STYLE_OVERRIDE=Adwaita-Dark`/`Adwaita` for Qt apps. Static files under
  `/etc/flatpak/overrides/` were not read by Flatpak here; use
  `flatpak override --user` (as theme-sync does). The Bitwarden-specific
  `DISPLAY_MODE=WAYLAND` override was removed along with Bitwarden.
- Enabled GNOME extensions via
  `files/gschema-overrides/zz1-silverblue-hybrid.gschema.override`:
  `background-logo@fedorahosted.org`, `appindicatorsupport@rgcjonas.gmail.com`,
  `dash-to-dock@micxgx.gmail.com`, `gsconnect@andyholmes.github.io`,
  `caffeine@patapon.info`,
  `user-theme@gnome-shell-extensions.gcampax.github.com`.

### Files / scripts summary

- `files/system/etc/silverblue-hybrid` — marker checked by
  `switch-to-hybrid.sh`.
- `files/system/etc/profile.d/{20-prompt.sh,90-qt-theme.sh,99-eza.sh}`
- `files/system/etc/environment.d/90-theme-sync.conf`
- `files/system/etc/flatpak/overrides/global`
- `files/system/usr/libexec/theme-sync`
- `files/systemd/user/theme-sync.service`
- `files/gschema-overrides/zz1-silverblue-hybrid.gschema.override`
- `files/scripts/install-opencode.sh`, `files/scripts/install-themes.sh`
- `files/system/etc/skel/.config/nvim/**` — LazyVim config.

## Build/test loop on the dev host

```bash
cd ~/Projects/silverblue-hybrid

# Make change, regenerate + inspect
./scripts/overlay sync
./scripts/overlay list
./scripts/overlay push "message"   # commits + pushes (if not already committed)
# or: git add -A && ./scripts/overlay push "message"

# Watch the triggered build (~4-9 min)
gh run list --repo C0d3C0r34u5/silverblue-hybrid --limit 2
gh run watch <run-id> --repo C0d3C0r34u5/silverblue-hybrid --exit-status --interval 15
```

Verify published image with rootful podman (on the old host `pkexec` was
passwordless via the polkit rule; `env -i ... TERM=xterm-256color` avoids
empty output quirk):

```bash
IMG=ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest
env -i HOME=/home/brett PATH=/usr/local/bin:/usr/bin:/bin TERM=xterm-256color \
  /usr/bin/pkexec /usr/bin/podman pull "$IMG"
env -i HOME=/home/brett PATH=/usr/local/bin:/usr/bin:/bin \
  /usr/bin/pkexec /usr/bin/podman run --rm "$IMG" sh -c '
    rpm -q google-chrome-stable 2>&1
    cat /usr/share/bluebuild/default-flatpaks/system/install
  '
```

System Flatpaks are not stored inside the container image; they are installed
on first boot by `system-flatpak-setup.timer` (about 30s after boot) using
`/usr/share/bluebuild/default-flatpaks/system/install`. On the test VM they
end up in `/var/lib/flatpak/app`.

### Test VM (KVM/libvirt, host only)

```bash
# stop/remove any existing VM
virsh -c qemu:///system shutdown silverblue-hybrid || true
# wait until 'shut off' (or virsh destroy), then:
cd ~/Projects/silverblue-hybrid
pkexec rm -rf vm/output/qcow2
./scripts/build-vm.sh                 # rootful podman + bootc-image-builder -> qcow2
virsh -c qemu:///system undefine --nvram silverblue-hybrid || true
START=1 ./scripts/create-vm.sh
virsh -c qemu:///system domifaddr silverblue-hybrid --source lease
virsh -c qemu:///system screenshot silverblue-hybrid /tmp/opencode/vm.ppm
magick /tmp/opencode/vm.ppm -resize 1024x /tmp/opencode/vm.png
```

- VM login: `brett` / `silverblue` (from `vm/config.toml`; local test only).
- Defaults: 4 GiB RAM, 4 vCPUs, UEFI, virtio disk/network, SPICE display.
- `vm/output/` and `*.qcow2` are gitignored.
- `qemu-guest-agent` is present but guest-exec runs in a restricted SELinux
  domain; use `virsh screenshot` + `virsh send-key KEY_*` for GUI checks, and
  `/bin/ls /var/lib/flatpak/app` via guest-exec to verify installed Flatpaks.
  Avoid sending stray key events to the VM desktop.
- The old host had the no-prompt pkexec polkit rule; if it is gone after
  reinstall, either approve prompts or recreate the rule shown above.

## Important decisions / cautions

- Stay on BlueBuild + `quay.io/fedora-ostree-desktops/silverblue:45`.
- Do not use `rpm-ostree install` / `dnf upgrade` on the installed host; bake
  changes into `overlay.yaml` and rebuild.
- User prefers GNOME apps from the requested list as **RPMs**, not Flatpaks;
  only Chrome, Resources, and Extension Manager are intentionally Flatpaks.
- Mission Center was removed in favor of Resources.
- Bitwarden Flatpak was removed at the user's request (they will use the
  browser extension); Homebrew was requested and is installed via the
  BlueBuild `brew` module.
- Google Chrome is now the Flatpak `com.google.Chrome`, not RPM. Historical
  note: the earlier RPM path used the built-in disabled `google-chrome` repo
  and BlueBuild optfix moved `/opt` files to `/usr/lib/opt`; that is no longer
  active.
- `gnome-software` + `gnome-software-rpm-ostree` are installed; GNOME Software
  updates Flatpaks/firmware and may show OS updates (rpm-ostreed recognizes
  the custom container origin), but the reliable OS update path is
  `sudo bootc upgrade` (or `--apply`). Automatic image updates are **disabled**
  by default because `bootc-fetch-apply-updates.timer` is not enabled. If
  enabling it via `systemd.system.enabled`, note it runs
  `bootc upgrade --apply --quiet` and reboots automatically.
- Never commit `cosign.key` or expose the passphrase; `cosign.pub` and the
  checksum/public policy are safe to commit. `SIGNING_SECRET` value equals the
  contents of `cosign.key`; restore with
  `gh secret set SIGNING_SECRET --repo C0d3C0r34u5/silverblue-hybrid < cosign.key`.
- Installer USB note: writing Fedora Silverblue ISO via Fedora Media Writer
  wipes the whole USB; keep the encrypted key backup on Google Drive and/or a
  separate data USB; `switch-to-hybrid.sh` can be downloaded from the public
  repo if needed.
- For the user's single-laptop reinstall, the key backup and this repo on
  GitHub are the recovery points; the installed system needs neither the repo
  nor the private key to update.
