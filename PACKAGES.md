# Fedora Silverblue 45 package inventory

Source image: `ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest` (stock Silverblue 45 + signing)

Total RPM packages: **1512**

## Summary

| Category | Packages |
|---|---:|
| Default GUI apps & desktop services | 32 |
| GNOME desktop core & Shell | 29 |
| Desktop integration, portals & metadata | 11 |
| Icons, cursors, wallpapers & themes | 14 |
| Fonts, text & language data | 175 |
| Audio & multimedia | 117 |
| Graphics, display & input | 122 |
| Networking & connectivity | 115 |
| Printing, scanning & colour | 47 |
| Hardware, firmware & power | 58 |
| Containers & virtualization | 35 |
| System base, boot & updates | 101 |
| Security, authentication & crypto | 63 |
| Storage & filesystems | 42 |
| GTK / GNOME libraries & desktop services | 60 |
| Qt / KDE libraries | 13 |
| Python runtime & libraries | 63 |
| Other language runtimes & bindings | 6 |
| Development & build tools | 36 |
| Terminal & CLI utilities | 54 |
| Core libraries & runtime | 319 |

## Default GUI apps & desktop services

- `firefox` — Web browser
- `firefox-langpacks` — Web browser (locales)
- `gnome-browser-connector` — Browser GNOME Shell connector
- `gnome-color-manager` — Colour management UI
- `gnome-disk-utility` — Disks
- `gnome-initial-setup` — First-login setup
- `gnome-online-accounts` — Online Accounts
- `gnome-online-accounts-libs` — Online Accounts libraries
- `gnome-remote-desktop` — Remote Desktop
- `gnome-software` — Software store
- `gnome-software-rpm-ostree` — Software store rpm-ostree backend
- `gnome-system-monitor` — System Monitor
- `gnome-tour` — Welcome tour
- `gnome-user-share` — File sharing (WebDAV)
- `malcontent` — Parental controls library
- `malcontent-control` — Parental Controls
- `malcontent-libs` — Parental controls library
- `malcontent-ui-libs` — Parental controls UI
- `nautilus` — File manager (Files)
- `nautilus-extensions` — File manager plugin
- `orca` — Screen reader
- `papers-libs` — Document previewer libraries
- `papers-nautilus` — Nautilus document props
- `papers-previewer` — Document previewer
- `papers-thumbnailer` — Document thumbnails
- `ptyxis` — Terminal
- `rygel` — DLNA sharing
- `tecla` — Keyboard layout viewer
- `xdg-desktop-portal` — Portal service
- `xdg-desktop-portal-gnome` — GNOME portal backend
- `xdg-desktop-portal-gtk` — GTK portal backend
- `yelp` — Help viewer

## GNOME desktop core & Shell

`accountsservice`, `accountsservice-libs`, `gdm`, `gnome-app-list`, `gnome-autoar`, `gnome-backgrounds`, `gnome-bluetooth`, `gnome-bluetooth-libs`, `gnome-classic-session`, `gnome-control-center`, `gnome-control-center-filesystem`, `gnome-desktop3`, `gnome-desktop4`, `gnome-epub-thumbnailer`, `gnome-menus`, `gnome-session`, `gnome-session-wayland-session`, `gnome-settings-daemon`, `gnome-shell`, `gnome-shell-common`, `gnome-shell-extension-apps-menu`, `gnome-shell-extension-background-logo`, `gnome-shell-extension-common`, `gnome-shell-extension-launch-new-instance`, `gnome-shell-extension-places-menu`, `gnome-shell-extension-window-list`, `gnome-user-docs`, `mutter`, `mutter-common`

## Desktop integration, portals & metadata

`appstream`, `appstream-data`, `bubblewrap`, `desktop-file-utils`, `gsettings-desktop-schemas`, `redhat-menus`, `shared-mime-info`, `xdg-dbus-proxy`, `xdg-user-dirs`, `xdg-user-dirs-gtk`, `xdg-utils`

## Icons, cursors, wallpapers & themes

`adwaita-cursor-theme`, `adwaita-icon-theme`, `adwaita-icon-theme-legacy`, `color-filesystem`, `desktop-backgrounds-gnome`, `f45-backgrounds-base`, `f45-backgrounds-gnome`, `f45-backgrounds-gnome-time-of-day`, `fedora-logos`, `fedora-logos-httpd`, `fedora-workstation-backgrounds`, `hicolor-icon-theme`, `mozilla-filesystem`, `sound-theme-freedesktop`

## Fonts, text & language data

`abattis-cantarell-fonts`, `abattis-cantarell-vf-fonts`, `adobe-source-code-pro-fonts`, `adwaita-mono-fonts`, `adwaita-sans-fonts`, `cldr-emoji-annotation`, `cldr-emoji-annotation-dtd`, `default-fonts-am`, `default-fonts-ar`, `default-fonts-as`, `default-fonts-ast`, `default-fonts-be`, `default-fonts-bg`, `default-fonts-bn`, `default-fonts-bo`, `default-fonts-br`, `default-fonts-chr`, `default-fonts-cjk-mono`, `default-fonts-cjk-sans`, `default-fonts-cjk-serif`, `default-fonts-core-emoji`, `default-fonts-core-math`, `default-fonts-core-mono`, `default-fonts-core-sans`, `default-fonts-core-serif`, `default-fonts-dv`, `default-fonts-dz`, `default-fonts-el`, `default-fonts-eo`, `default-fonts-eu`, `default-fonts-fa`, `default-fonts-got`, `default-fonts-gu`, `default-fonts-he`, `default-fonts-hi`, `default-fonts-hy`, `default-fonts-ia`, `default-fonts-ii`, `default-fonts-iu`, `default-fonts-ka`, `default-fonts-kab`, `default-fonts-km`, `default-fonts-kn`, `default-fonts-ku`, `default-fonts-lo`, `default-fonts-mai`, `default-fonts-ml`, `default-fonts-mni`, `default-fonts-mr`, `default-fonts-my`, `default-fonts-nb`, `default-fonts-ne`, `default-fonts-nn`, `default-fonts-nqo`, `default-fonts-nr`, `default-fonts-nso`, `default-fonts-or`, `default-fonts-other-mono`, `default-fonts-other-sans`, `default-fonts-other-serif`, `default-fonts-pa`, `default-fonts-ru`, `default-fonts-sat`, `default-fonts-si`, `default-fonts-ss`, `default-fonts-syr`, `default-fonts-ta`, `default-fonts-te`, `default-fonts-th`, `default-fonts-tn`, `default-fonts-ts`, `default-fonts-uk`, `default-fonts-ur`, `default-fonts-ve`, `default-fonts-vi`, `default-fonts-xh`, `default-fonts-yi`, `default-fonts-zu`, `fontconfig`, `fonts-filesystem`, `fribidi`, `gdouros-symbola-fonts`, `ghostscript-tools-fontutils`, `google-droid-sans-fonts`, `google-noto-color-emoji-fonts`, `google-noto-emoji-fonts`, `google-noto-fonts-common`, `google-noto-naskh-arabic-vf-fonts`, `google-noto-sans-arabic-vf-fonts`, `google-noto-sans-armenian-vf-fonts`, `google-noto-sans-bengali-vf-fonts`, `google-noto-sans-canadian-aboriginal-vf-fonts`, `google-noto-sans-cherokee-vf-fonts`, `google-noto-sans-cjk-vf-fonts`, `google-noto-sans-devanagari-vf-fonts`, `google-noto-sans-ethiopic-vf-fonts`, `google-noto-sans-georgian-vf-fonts`, `google-noto-sans-gothic-fonts`, `google-noto-sans-gujarati-vf-fonts`, `google-noto-sans-gurmukhi-vf-fonts`, `google-noto-sans-hebrew-vf-fonts`, `google-noto-sans-kannada-vf-fonts`, `google-noto-sans-khmer-vf-fonts`, `google-noto-sans-lao-vf-fonts`, `google-noto-sans-math-fonts`, `google-noto-sans-meetei-mayek-vf-fonts`, `google-noto-sans-mono-cjk-vf-fonts`, `google-noto-sans-mono-vf-fonts`, `google-noto-sans-nko-fonts`, `google-noto-sans-ol-chiki-vf-fonts`, `google-noto-sans-oriya-vf-fonts`, `google-noto-sans-sinhala-vf-fonts`, `google-noto-sans-symbols-2-fonts`, `google-noto-sans-symbols-vf-fonts`, `google-noto-sans-syriac-vf-fonts`, `google-noto-sans-tamil-vf-fonts`, `google-noto-sans-telugu-vf-fonts`, `google-noto-sans-thaana-vf-fonts`, `google-noto-sans-thai-vf-fonts`, `google-noto-sans-vf-fonts`, `google-noto-sans-yi-fonts`, `google-noto-serif-armenian-vf-fonts`, `google-noto-serif-bengali-vf-fonts`, `google-noto-serif-cjk-vf-fonts`, `google-noto-serif-devanagari-vf-fonts`, `google-noto-serif-ethiopic-vf-fonts`, `google-noto-serif-georgian-vf-fonts`, `google-noto-serif-gujarati-vf-fonts`, `google-noto-serif-gurmukhi-vf-fonts`, `google-noto-serif-hebrew-vf-fonts`, `google-noto-serif-kannada-vf-fonts`, `google-noto-serif-khmer-vf-fonts`, `google-noto-serif-lao-vf-fonts`, `google-noto-serif-oriya-vf-fonts`, `google-noto-serif-sinhala-vf-fonts`, `google-noto-serif-tamil-vf-fonts`, `google-noto-serif-telugu-vf-fonts`, `google-noto-serif-thai-vf-fonts`, `google-noto-serif-vf-fonts`, `graphite2`, `harfbuzz`, `harfbuzz-icu`, `iso-codes`, `jomolhari-fonts`, `julietaula-montserrat-fonts`, `langpacks-fonts-en`, `langtable`, `libXfont2`, `liberation-mono-fonts`, `liberation-sans-fonts`, `liberation-serif-fonts`, `libfontenc`, `madan-fonts`, `open-sans-fonts`, `paktype-naskh-basic-fonts`, `rit-meera-new-fonts`, `rit-rachana-fonts`, `sil-padauk-fonts`, `stix-fonts`, `uchardet`, `unicode-ucd`, `urw-base35-bookman-fonts`, `urw-base35-c059-fonts`, `urw-base35-d050000l-fonts`, `urw-base35-fonts`, `urw-base35-fonts-common`, `urw-base35-gothic-fonts`, `urw-base35-nimbus-mono-ps-fonts`, `urw-base35-nimbus-roman-fonts`, `urw-base35-nimbus-sans-fonts`, `urw-base35-p052-fonts`, `urw-base35-standard-symbols-ps-fonts`, `urw-base35-z003-fonts`, `vazirmatn-vf-fonts`, `words`

## Audio & multimedia

`SDL3`, `alsa-lib`, `alsa-sof-firmware`, `alsa-ucm`, `alsa-utils`, `aribb24`, `cdparanoia-libs`, `codec2`, `espeak-ng`, `faad2-libs`, `fdk-aac-free`, `ffmpeg-free`, `fftw-libs-double`, `fftw-libs-single`, `flac-libs`, `flite`, `game-music-emu`, `gamemode`, `gsm`, `gsound`, `gst-editing-services`, `gst-thumbnailers`, `gstreamer1`, `gstreamer1-plugin-dav1d`, `gstreamer1-plugin-libav`, `gstreamer1-plugins-bad-free`, `gstreamer1-plugins-bad-free-libs`, `gstreamer1-plugins-base`, `gstreamer1-plugins-good`, `gstreamer1-plugins-good-qt6`, `gstreamer1-plugins-ugly-free`, `ilbc`, `lame-libs`, `liba52`, `libaom`, `libass`, `libassuan`, `libavc1394`, `libavcodec-free`, `libavdevice-free`, `libavfilter-free`, `libavformat-free`, `libavif`, `libavutil-free`, `libbluray`, `libcaca`, `libcdio`, `libcdio-paranoia`, `libcue`, `libdav1d`, `libdvdnav`, `libdvdread`, `libheif`, `libheif-ffmpeg`, `libmodplug`, `libmpeg2`, `libnice`, `libopenmpt`, `libshout`, `libsrtp`, `libswresample-free`, `libswscale-free`, `libtheora`, `libv4l`, `libvisual`, `libvpx`, `libwebp`, `lpcnetfreedv`, `mpg123-libs`, `noopenh264`, `openal-soft`, `opencore-amr`, `opus`, `orc`, `pcaudiolib`, `pipewire`, `pipewire-alsa`, `pipewire-config-raop`, `pipewire-gstreamer`, `pipewire-jack-audio-connection-kit`, `pipewire-jack-audio-connection-kit-libs`, `pipewire-libs`, `pipewire-plugin-libcamera`, `pipewire-pulseaudio`, `pipewire-utils`, `portaudio`, `pulseaudio-libs`, `pulseaudio-libs-glib2`, `pulseaudio-utils`, `rav1e-libs`, `rubberband-libs`, `sdl2-compat`, `snappy`, `soundtouch`, `soxr`, `spandsp`, `speech-dispatcher`, `speech-dispatcher-espeak-ng`, `speech-dispatcher-libs`, `speech-dispatcher-utils`, `speex`, `srt-libs`, `svt-av1-libs`, `taglib`, `totem-pl-parser`, `twolame-libs`, `vid.stab`, `vo-amrwbenc`, `wavpack`, `webrtc-audio-processing`, `wireplumber`, `wireplumber-libs`, `xevd-libs`, `xeve-libs`, `xvidcore`, `zimg`, `zvbi`

## Graphics, display & input

`ImageMagick`, `ImageMagick-libs`, `LibRaw`, `djvulibre-libs`, `exempi`, `exiv2`, `exiv2-libs`, `freeglut`, `gd`, `giflib`, `glx-utils`, `glycin-gtk4-libs`, `glycin-libs`, `glycin-loaders`, `glycin-thumbnailer`, `graphene`, `hidapi`, `highway`, `imath`, `intel-gmmlib`, `intel-mediasdk`, `jbig2dec-libs`, `jbigkit-libs`, `jxrlib`, `lcms2`, `leptonica`, `libX11`, `libX11-common`, `libX11-xcb`, `libXau`, `libXcomposite`, `libXcursor`, `libXdamage`, `libXdmcp`, `libXext`, `libXfixes`, `libXft`, `libXi`, `libXinerama`, `libXmu`, `libXpm`, `libXrandr`, `libXrender`, `libXres`, `libXt`, `libXtst`, `libXv`, `libXxf86vm`, `libdisplay-info`, `libdrm`, `libepoxy`, `libevdev`, `libglvnd`, `libglvnd-egl`, `libglvnd-gles`, `libglvnd-glx`, `libglvnd-opengl`, `libinput`, `libpciaccess`, `libva`, `libva-intel-media-driver`, `libvdpau`, `libvpl`, `libwacom`, `libwacom-data`, `libwayland-client`, `libwayland-cursor`, `libwayland-egl`, `libwayland-server`, `libx86emu`, `libxcb`, `libxcrypt`, `libxcvt`, `libxkbcommon`, `libxkbcommon-x11`, `libxkbfile`, `libxml2`, `libxml2_2.13`, `libxmlb`, `libxshmfence`, `libxslt`, `lilv-libs`, `mesa-dri-drivers`, `mesa-filesystem`, `mesa-libEGL`, `mesa-libGL`, `mesa-libGLU`, `mesa-libgbm`, `mesa-vulkan-drivers`, `mtdev`, `openapv-libs`, `openexr-libs`, `openjpeg`, `openpace`, `pixman`, `setxkbmap`, `spirv-tools-libs`, `startup-notification`, `switcheroo-control`, `tesseract-common`, `tesseract-langpack-eng`, `tesseract-libs`, `tesseract-tessdata-doc`, `tslib`, `vulkan-loader`, `wl-clipboard`, `xcb-util`, `xcb-util-cursor`, `xcb-util-image`, `xcb-util-keysyms`, `xcb-util-renderutil`, `xcb-util-wm`, `xdriinfo`, `xhost`, `xkbcomp`, `xkeyboard-config`, `xmodmap`, `xorg-x11-server-Xwayland`, `xorg-x11-xauth`, `xorg-x11-xinit`, `xprop`, `xrdb`

## Networking & connectivity

`ModemManager`, `ModemManager-glib`, `NetworkManager`, `NetworkManager-adsl`, `NetworkManager-bluetooth`, `NetworkManager-config-connectivity-fedora`, `NetworkManager-libnm`, `NetworkManager-openconnect`, `NetworkManager-openconnect-gnome`, `NetworkManager-openvpn`, `NetworkManager-openvpn-gnome`, `NetworkManager-ppp`, `NetworkManager-wifi`, `NetworkManager-wwan`, `avahi`, `avahi-glib`, `avahi-gobject`, `avahi-libs`, `avahi-tools`, `bind-libs`, `bind-utils`, `chrony`, `cifs-utils`, `cifs-utils-info`, `curl`, `cyrus-sasl-gssapi`, `cyrus-sasl-lib`, `cyrus-sasl-plain`, `dns-root-data`, `dnsmasq`, `ethtool`, `firewalld`, `firewalld-filesystem`, `freerdp-libs`, `gnutls`, `gnutls-dane`, `gssproxy`, `httpd`, `httpd-core`, `httpd-filesystem`, `httpd-tools`, `iproute`, `ipset`, `ipset-libs`, `iptables-libs`, `iptables-nft`, `iputils`, `iw`, `krb5-libs`, `libcurl`, `libndp`, `libnetfilter_conntrack`, `libnl3`, `libssh`, `libssh-config`, `libsss_certmap`, `libsss_idmap`, `libsss_nss_idmap`, `libsss_sudo`, `mobile-broadband-provider-info`, `mod_dnssd`, `mod_http2`, `mod_lua`, `mtr`, `net-snmp-libs`, `nettle`, `nettle3.10`, `nfs-client-utils`, `nfs-common-utils`, `nfs-utils`, `nfsv3-client-utils`, `nfsv4-client-utils`, `nftables`, `nftables-services`, `ngtcp2`, `ngtcp2-crypto-gnutls`, `ngtcp2-crypto-ossl`, `nss-mdns`, `openconnect`, `openldap`, `openpgm`, `openssh`, `openssh-clients`, `openssh-server`, `openvpn`, `ppp`, `publicsuffix-list-dafsa`, `rdma-core-common`, `realmd`, `rpcbind`, `rsync`, `samba-client`, `samba-client-libs`, `samba-common`, `samba-core-libs`, `samba-ndr-libs`, `sssd-client`, `sssd-common`, `sssd-kcm`, `sssd-krb5-common`, `sssd-nfs-idmap`, `unbound-anchor`, `unbound-libs`, `usb_modeswitch`, `usb_modeswitch-data`, `vpnc-script`, `wget2`, `wget2-libs`, `wget2-wget`, `whois`, `whois-nls`, `wireguard-tools`, `wireless-regdb`, `wpa_supplicant`, `wsdd`

## Printing, scanning & colour

`adobe-mappings-cmap`, `adobe-mappings-cmap-deprecated`, `adobe-mappings-pdf`, `c2esp`, `colord`, `colord-gtk4`, `colord-libs`, `cups`, `cups-browsed`, `cups-client`, `cups-filesystem`, `cups-filters`, `cups-filters-driverless`, `cups-ipptool`, `cups-libs`, `cups-pk-helper`, `dymo-cups-drivers`, `ghostscript`, `ghostscript-tools-printing`, `gutenprint`, `gutenprint-cups`, `gutenprint-libs`, `hplip`, `hplip-common`, `hplip-libs`, `ipp-usb`, `libgs`, `libgsf`, `libpaper`, `libsane-airscan`, `libsane-hpaio`, `paps`, `pdfio`, `poppler`, `poppler-data`, `poppler-glib`, `poppler-utils`, `printer-driver-brlaser`, `qrencode-libs`, `sane-airscan`, `sane-backends`, `sane-backends-drivers-cameras`, `sane-backends-drivers-scanners`, `sane-backends-libs`, `splix`, `system-config-printer-libs`, `system-config-printer-udev`

## Hardware, firmware & power

`amd-gpu-firmware`, `amd-ucode-firmware`, `b43-fwcutter`, `b43-openfwwf`, `bluez`, `bluez-cups`, `bluez-libs`, `bluez-obexd`, `bolt`, `brcmfmac-firmware`, `cirrus-audio-firmware`, `dmidecode`, `efibootmgr`, `fwupd`, `fwupd-efi`, `fwupd-plugin-modem-manager`, `fwupd-plugin-uefi-capsule-data`, `hdparm`, `hwdata`, `hwinfo-libs`, `iio-sensor-proxy`, `intel-audio-firmware`, `intel-gpu-firmware`, `intel-lpmd`, `intel-npu-firmware`, `intel-vpl-gpu-rt`, `intel-vsc-firmware`, `libatasmart`, `libblockdev`, `libblockdev-crypto`, `libblockdev-fs`, `libblockdev-loop`, `libblockdev-mdraid`, `libblockdev-nvme`, `libblockdev-part`, `libblockdev-smart`, `libblockdev-swap`, `libblockdev-utils`, `libcamera`, `libcamera-ipa`, `libgphoto2`, `libgusb`, `linux-firmware`, `linux-firmware-whence`, `lm_sensors-libs`, `mcelog`, `microcode_ctl`, `nvme-cli`, `nxpwireless-firmware`, `pciutils`, `pciutils-libs`, `thermald`, `tuned`, `tuned-ppd`, `udisks2`, `upower`, `upower-libs`, `usbutils`

## Containers & virtualization

`aardvark-dns`, `buildah`, `capstone`, `catatonit`, `conmon`, `container-selinux`, `containers-common`, `containers-common-extra`, `criu`, `criu-libs`, `crun`, `fuse-overlayfs`, `hyperv-daemons`, `hyperv-daemons-license`, `hypervfcopyd`, `hypervkvpd`, `hypervvssd`, `libosinfo`, `netavark`, `open-vm-tools`, `open-vm-tools-desktop`, `osinfo-db`, `osinfo-db-tools`, `passt`, `passt-selinux`, `podman`, `podman-sequoia`, `qemu-guest-agent`, `qemu-user-static-aarch64`, `skopeo`, `spice-vdagent`, `spice-webdavd`, `toolbox`, `virt-what`, `virtualbox-guest-additions`

## System base, boot & updates

`PackageKit-glib`, `acl`, `alternatives`, `attr`, `bootc`, `bootupd`, `composefs`, `composefs-libs`, `dbus`, `dbus-broker`, `dbus-common`, `dbus-libs`, `distribution-gpg-keys`, `dnf5`, `dnf5-plugins`, `dnf5daemon-server`, `dnf5daemon-server-polkit`, `dracut`, `efi-filesystem`, `efivar-libs`, `flatpak`, `flatpak-libs`, `flatpak-selinux`, `flatpak-session-helper`, `grub2-common`, `grub2-efi-ia32`, `grub2-efi-x64`, `grub2-pc`, `grub2-pc-modules`, `grub2-tools`, `grub2-tools-minimal`, `hostname`, `icu-tzdata`, `initscripts-service`, `kernel`, `kernel-core`, `kernel-modules`, `kernel-modules-core`, `kernel-modules-extra`, `kernel-tools`, `kernel-tools-libs`, `kmod`, `kmod-libs`, `kmscon`, `kmscon-freetype`, `libdnf5`, `libdnf5-cli`, `libdnf5-plugin-appstream`, `libdnf5-plugin-expired-pgp-keys`, `libdnf5-plugin-systemd-inhibit`, `libmodulemd`, `librepo`, `libreport-filesystem`, `libsolv`, `logrotate`, `memstrack`, `mokutil`, `numactl-libs`, `os-prober`, `ostree`, `ostree-libs`, `plymouth`, `plymouth-core-libs`, `plymouth-graphics-libs`, `plymouth-plugin-label`, `plymouth-plugin-two-step`, `plymouth-scripts`, `plymouth-system-theme`, `plymouth-theme-spinner`, `polkit`, `polkit-libs`, `prefixdevname`, `redhat-systemd-presets`, `redhat-systemd-presets-common`, `redhat-systemd-presets-desktop`, `redhat-systemd-presets-desktop-atomic`, `rpm`, `rpm-libs`, `rpm-ostree`, `rpm-ostree-libs`, `rpm-plugin-audit`, `rpm-plugin-dbus-announce`, `rpm-plugin-selinux`, `rpm-sequoia`, `rpm-sign-libs`, `rtkit`, `shim-ia32`, `shim-x64`, `systemd`, `systemd-container`, `systemd-import-keys`, `systemd-libs`, `systemd-networkd`, `systemd-oomd-defaults`, `systemd-pam`, `systemd-resolved`, `systemd-shared`, `systemd-sysusers`, `systemd-udev`, `tzdata`, `uresourced`

## Security, authentication & crypto

`audit`, `audit-libs`, `audit-rules`, `ca-certificates`, `checkpolicy`, `cracklib`, `cracklib-dicts`, `crypto-policies`, `crypto-policies-scripts`, `fips-provider`, `fprintd`, `fprintd-pam`, `gcr`, `gcr-libs`, `gcr3`, `gcr3-base`, `gnupg2`, `gnupg2-dirmngr`, `gnupg2-gpg-agent`, `gnupg2-gpgconf`, `gnupg2-keyboxd`, `gnupg2-scdaemon`, `gnupg2-verify`, `gpgme`, `gpgmepp`, `ima-evm-utils-libs`, `keyutils`, `keyutils-libs`, `libcap`, `libcap-ng`, `libcap-ng-python3`, `libfprint`, `libgcrypt`, `libgpg-error`, `libkcapi`, `libkcapi-hasher`, `libkcapi-hmaccalc`, `libseccomp`, `libsecret`, `libselinux`, `libselinux-utils`, `mkpasswd`, `oo7-daemon`, `oo7-portal`, `opensc`, `opensc-libs`, `openssl`, `openssl-libs`, `p11-kit`, `p11-kit-server`, `p11-kit-trust`, `pcsc-lite`, `pcsc-lite-ccid`, `pcsc-lite-libs`, `pkcs11-helper`, `pkcs11-provider`, `policycoreutils`, `policycoreutils-python-utils`, `selinux-policy`, `selinux-policy-targeted`, `tpm2-tools`, `tpm2-tss`, `tpm2-tss-fapi`

## Storage & filesystems

`btrfs-progs`, `compsize`, `cryptsetup`, `cryptsetup-libs`, `device-mapper`, `device-mapper-event`, `device-mapper-event-libs`, `device-mapper-libs`, `device-mapper-persistent-data`, `dosfstools`, `e2fsprogs`, `e2fsprogs-libs`, `exfatprogs`, `f2fs-tools`, `fuse-common`, `fuse3`, `fuse3-libs`, `gvfs`, `gvfs-afc`, `gvfs-client`, `gvfs-fuse`, `gvfs-goa`, `gvfs-gphoto2`, `gvfs-mtp`, `gvfs-smb`, `hfsplus-tools`, `kpartx`, `libarchive`, `libbytesize`, `libnvme`, `lvm2`, `lvm2-libs`, `mdadm`, `nilfs-utils`, `ntfs-3g`, `ntfs-3g-libs`, `ntfs-3g-system-compression`, `ntfsprogs`, `volume_key-libs`, `xfsprogs`, `zram-generator`, `zram-generator-defaults`

## GTK / GNOME libraries & desktop services

`at-spi2-atk`, `at-spi2-core`, `atk`, `cairo`, `cairo-gobject`, `cairomm1.16`, `epiphany-runtime`, `evolution-data-server`, `evolution-data-server-langpacks`, `evolution-ews-core`, `evolution-ews-langpacks`, `gdk-pixbuf2`, `geoclue2`, `geoclue2-libs`, `geocode-glib`, `glib-networking`, `glib2`, `glibc`, `glibc-all-langpacks`, `glibc-common`, `glibc-gconv-extra`, `glibmm2.68`, `gobject-introspection`, `gtk-update-icon-cache`, `gtk3`, `gtk4`, `gtkmm4.0`, `gtksourceview5`, `gweather-locations`, `gweather-locations-common`, `json-glib`, `libadwaita`, `libgee`, `libgtop2`, `libgudev`, `libgweather`, `libgxps`, `libhandy`, `libical`, `libical-glib`, `libjpeg-turbo`, `libmediaart`, `libpng`, `libportal`, `libportal-gtk4`, `libproxy`, `libsoup3`, `libtiff`, `localsearch`, `msgraph`, `pango`, `pangomm2.48`, `rest`, `tinysparql`, `vte-profile`, `vte291`, `vte291-gtk4`, `webkit2gtk4.1`, `webkitgtk6.0`, `yelp-libs`

## Qt / KDE libraries

`kde-filesystem`, `kf6-filesystem`, `kf6-karchive`, `kf6-kimageformats`, `qt6-filesystem`, `qt6-qtbase`, `qt6-qtbase-common`, `qt6-qtbase-gui`, `qt6-qtdeclarative`, `qt6-qtsvg`, `qt6-qttranslations`, `qt6-qtwayland`, `qt6-qtwayland-adwaita-decoration`

## Python runtime & libraries

`python-pip-wheel`, `python-unversioned-command`, `python3`, `python3-anyio`, `python3-argcomplete`, `python3-audit`, `python3-boto3`, `python3-botocore`, `python3-brlapi`, `python3-cairo`, `python3-certifi`, `python3-charset-normalizer`, `python3-click`, `python3-cups`, `python3-dasbus`, `python3-dateutil`, `python3-dbus`, `python3-distro`, `python3-enchant`, `python3-file-magic`, `python3-firewall`, `python3-gobject`, `python3-gobject-base`, `python3-h11`, `python3-html2text`, `python3-httpcore`, `python3-httpx`, `python3-ibus`, `python3-idna`, `python3-jmespath`, `python3-langtable`, `python3-libdnf5`, `python3-libs`, `python3-libselinux`, `python3-libsemanage`, `python3-linux-procfs`, `python3-louis`, `python3-nftables`, `python3-olefile`, `python3-packaging`, `python3-pam`, `python3-perf`, `python3-pexpect`, `python3-pillow`, `python3-policycoreutils`, `python3-psutil`, `python3-ptyprocess`, `python3-pyatspi`, `python3-pyaudio`, `python3-pyinotify`, `python3-pysocks`, `python3-pyudev`, `python3-pyxdg`, `python3-pyyaml`, `python3-rapidfuzz`, `python3-regex`, `python3-requests`, `python3-s3transfer`, `python3-setools`, `python3-six`, `python3-speechd`, `python3-urllib3`, `python3-urllib3+socks`

## Other language runtimes & bindings

`gjs`, `javascriptcoregtk4.1`, `javascriptcoregtk6.0`, `lua-libs`, `mozjs140`, `tcl`

## Development & build tools

`abseil-cpp`, `boost-atomic`, `boost-chrono`, `boost-container`, `boost-date-time`, `boost-thread`, `cmake-filesystem`, `cpp`, `diffutils`, `double-conversion`, `elfutils-debuginfod-client`, `elfutils-libelf`, `elfutils-libs`, `fmt`, `gdbm`, `gdbm-libs`, `gettext`, `gettext-envsubst`, `gettext-libs`, `gettext-runtime`, `inih`, `inih-cpp`, `libtool-ltdl`, `llvm-filesystem`, `llvm-libs`, `pkgconf`, `pkgconf-m4`, `pkgconf-pkg-config`, `protobuf-cpp`, `protobuf3-c`, `rpm-build-libs`, `sdbus-cpp`, `tinyxml2`, `xml-common`, `xmlsec1`, `xmlsec1-openssl`

## Terminal & CLI utilities

`7zip`, `antiword`, `bash`, `bash-color-prompt`, `bash-completion`, `bc`, `bzip2`, `bzip2-libs`, `coreutils`, `coreutils-common`, `cpio`, `emacs-filesystem`, `file`, `findutils`, `fpaste`, `gawk`, `gawk-all-langpacks`, `git-core`, `git-core-doc`, `grep`, `groff-base`, `gzip`, `jq`, `less`, `lrzsz`, `lsof`, `lz4-libs`, `mailcap`, `man-db`, `man-pages`, `mpage`, `nano`, `nano-default-editor`, `pinfo`, `procps-ng`, `psmisc`, `quota`, `quota-nls`, `sed`, `sos`, `tar`, `time`, `tree`, `unzip`, `util-linux`, `util-linux-core`, `vim-data`, `vim-minimal`, `which`, `xxd`, `xz`, `xz-libs`, `zip`, `zstd`

## Core libraries & runtime

`anthy-unicode`, `apr`, `apr-util`, `apr-util-lmdb`, `apr-util-openssl`, `atheros-firmware`, `authselect`, `authselect-libs`, `braille-printer-app`, `brlapi`, `brltty`, `c-ares`, `cjson`, `dconf`, `default-editor`, `dotconf`, `duktape`, `enchant2`, `expat`, `fedora-bookmarks`, `fedora-chromium-config`, `fedora-chromium-config-gnome`, `fedora-flathub-remote`, `fedora-gpg-keys`, `fedora-release-common`, `fedora-release-identity-silverblue`, `fedora-release-ostree-desktop`, `fedora-release-silverblue`, `fedora-repos`, `fedora-repos-archive`, `fedora-third-party`, `fedora-workstation-repositories`, `file-libs`, `filesystem`, `freetype`, `fstrm`, `gmp`, `gnulib-l10n`, `gssdp`, `gupnp`, `gupnp-av`, `gupnp-dlna`, `gupnp-igd`, `hiredis`, `hunspell`, `hunspell-en`, `hunspell-en-AU`, `hunspell-en-CA`, `hunspell-en-GB`, `hunspell-en-US`, `hunspell-filesystem`, `hyphen`, `ibus`, `ibus-anthy`, `ibus-anthy-python`, `ibus-chewing`, `ibus-gtk3`, `ibus-gtk4`, `ibus-hangul`, `ibus-libpinyin`, `ibus-libs`, `ibus-m17n`, `ibus-setup`, `ibus-typing-booster`, `iptstate`, `iwlbluetooth-firmware`, `iwlegacy-firmware`, `iwlwifi-dvm-firmware`, `iwlwifi-mld-firmware`, `iwlwifi-mvm-firmware`, `jansson`, `json-c`, `kasumi-common`, `kasumi-unicode`, `kbd`, `kbd-legacy`, `kbd-misc`, `kyotocabinet-libs`, `langpacks-core-en`, `langpacks-en`, `libICE`, `libSM`, `libacl`, `libaio`, `libao`, `libaribcaption`, `libasyncns`, `libatomic`, `libattr`, `libb2`, `libbabeltrace2`, `libblkid`, `libbpf`, `libbrotli`, `libbs2b`, `libbsd`, `libcanberra`, `libcanberra-backend-alsa`, `libcanberra-backend-gstreamer`, `libcanberra-backend-pulse`, `libcanberra-gtk3`, `libcbor`, `libchewing`, `libchromaprint`, `libcloudproviders`, `libcom_err`, `libcupsfilters`, `libdaemon`, `libdatrie`, `libdc1394`, `libdecor`, `libdeflate`, `libdhash`, `libdovi`, `libebur128`, `libeconf`, `libedit`, `libei`, `libeis`, `libertas-firmware`, `libev`, `libevent`, `libexif`, `libfdisk`, `libffi`, `libfido2`, `libfsverity`, `libfyaml`, `libgcc`, `libgexiv2`, `libgomp`, `libhangul`, `libibverbs`, `libicu`, `libidn2`, `libiec61883`, `libieee1284`, `libijs`, `libimagequant`, `libimobiledevice`, `libimobiledevice-glue`, `libini_config`, `libjxl`, `libklvanc`, `libksba`, `liblastlog2`, `liblc3`, `libldac`, `libldb`, `liblerc`, `liblouis`, `liblouis-tables`, `liblouisutdml`, `liblouisutdml-utils`, `liblqr-1`, `libmanette`, `libmaxminddb`, `libmbim`, `libmbim-utils`, `libmd`, `libmediainfo`, `libmnl`, `libmount`, `libmpc`, `libmspack`, `libmtp`, `libmysofa`, `libnet`, `libnfnetlink`, `libnfsidmap`, `libnftnl`, `libnghttp2`, `libnghttp3`, `libnma`, `libnma-common`, `libnma-gtk4`, `libnotify`, `libnsl2`, `liboeffis`, `libogg`, `libopenjph`, `libpasswdqc`, `libpcap`, `libpfm`, `libphonenumber`, `libpinyin`, `libpinyin-data`, `libpipeline`, `libpkgconf`, `libplacebo`, `libplist`, `libppd`, `libpskc`, `libpsl`, `libpwquality`, `libqmi`, `libqmi-utils`, `libqrtr-glib`, `librabbitmq`, `libraqm`, `libraw1394`, `librist`, `librsvg2`, `libsamplerate`, `libsbc`, `libsemanage`, `libsepol`, `libshaderc`, `libsigc++30`, `libsmartcols`, `libsmbclient`, `libsndfile`, `libsodium`, `libspelling`, `libss`, `libstdc++`, `libstemmer`, `libtalloc`, `libtasn1`, `libtdb`, `libtevent`, `libtextstyle`, `libthai`, `libtinysparql`, `libtirpc`, `libtommath`, `libtraceevent`, `libtsm`, `libudfread`, `libudisks2`, `libultrahdr`, `libunibreak`, `libunistring`, `libunwind`, `liburing`, `libusb1`, `libusbmuxd`, `libuuid`, `libuv`, `libverto`, `libverto-libev`, `libvmaf`, `libvncserver`, `libvorbis`, `libwbclient`, `libwinpr`, `libwmf-lite`, `libwnck3`, `libyaml`, `libyuv`, `libzen`, `libzip`, `libzstd`, `lmdb-libs`, `lockdev`, `lttng-ust`, `lzo`, `m17n-db`, `m17n-lib`, `mpdecimal`, `mpfr`, `mt7xxx-firmware`, `ncurses`, `ncurses-base`, `ncurses-libs`, `npth`, `nspr`, `nss`, `nss-altfiles`, `nss-softokn`, `nss-softokn-freebl`, `nss-sysinit`, `nss-util`, `nvidia-gpu-firmware`, `oniguruma`, `pam`, `pam-libs`, `pam_afs_session`, `pam_oo7`, `pam_passwdqc`, `passim`, `passim-libs`, `passwdqc`, `passwdqc-utils`, `pcre2`, `pcre2-syntax`, `pcre2-utf16`, `pcre2-utf32`, `pinentry`, `pinentry-gnome3`, `popt`, `ptouch-driver`, `qcom-wwan-firmware`, `readline`, `realtek-firmware`, `rootfiles`, `serd`, `setup`, `shadow-utils`, `shadow-utils-subid`, `simdutf`, `slang`, `sord`, `sqlite-libs`, `sratom`, `sso-mib-libs`, `stoken-libs`, `sudo`, `tiwilink-firmware`, `udftools`, `uriparser`, `usbmuxd`, `userspace-rcu`, `xxhash-libs`, `yelp-xsl`, `zchunk-libs`, `zeromq`, `zix`, `zlib-ng-compat`
