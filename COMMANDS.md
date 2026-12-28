# overlay command cheat-sheet

`overlay` is installed at `~/.local/bin/overlay` and lives in `scripts/overlay`.
Every `install` / `remove` command updates `overlay.yaml`, regenerates
`recipes/recipe.yml`, commits, and pushes to GitHub (triggering the image
rebuild). Add `--no-push` to batch changes, or `--dry-run` to preview.

## Discover packages/apps

```bash
overlay search calculator                 # searches Fedora repos + Flathub
overlay search rpm neovim                 # or: overlay dnf search neovim
overlay search flatpak calendar           # or: overlay flatpak search calendar
```

## Install / remove RPMs (system image)

```bash
overlay install system htop neovim
overlay remove system yelp gnome-tour
overlay dnf install jq                    # same as install system
overlay dnf remove gnome-system-monitor    # same as remove system
```

## Install / remove Flatpaks (system-wide, Flathub)

```bash
overlay install flatpak org.mozilla.firefox com.github.tchx84.Flatseal
overlay remove flatpak org.gnome.Eog
overlay flatpak install io.missioncenter.MissionCenter
overlay flatpak remove org.gnome.Weather
```

## Other customisations

```bash
overlay install copr atim/starship
overlay install file ./my.conf /etc/skel/.config/my.conf
overlay remove file /etc/skel/.config/my.conf
overlay install script ./setup.sh
overlay remove script setup.sh
```

## Inspect / push

```bash
overlay list                              # alias: ls
overlay show                              # alias: cat
overlay status                            # overlay + git + latest build status
overlay sync                              # regenerate recipes/recipe.yml
overlay push "message"                    # commit + push pending changes
```

## Aliases

- `install` / `add`
- `remove` / `uninstall` / `rm`
- `list` / `ls`
- `show` / `cat`

## Installing on a laptop / new machine

```bash
git clone https://github.com/C0d3C0r34u5/silverblue-hybrid.git
cd silverblue-hybrid
./scripts/switch-to-hybrid.sh     # run, reboot, run again, reboot
```

After that: `sudo bootc upgrade && sudo systemctl reboot` to update.

## Updating the test VM

```bash
# inside the running VM
sudo bootc upgrade
sudo systemctl reboot

# or rebuild the VM disk from the latest published image
cd ~/Projects/silverblue-hybrid
./scripts/build-vm.sh
START=1 ./scripts/create-vm.sh
```
