#!/usr/bin/env bash
# Install MoreWaita + Adwaita Colors icon themes system-wide (/usr/share/icons)
# from pinned upstream commits at image build time.
set -euo pipefail

MOREWAITA_COMMIT=4cc08e84c77a3ebc5c20026282df93f67b5b44df
ADWAITA_COMMIT=7d838af258da4ca05040760301d05140aa858145

WORK=$(mktemp -d /tmp/sb-themes.XXXXXX)
trap 'rm -rf "$WORK"' EXIT

mkdir -p "$WORK/morewaita" "$WORK/adwaita"

echo "Downloading MoreWaita ($MOREWAITA_COMMIT)..."
curl -fsSL "https://github.com/somepaulo/MoreWaita/archive/${MOREWAITA_COMMIT}.tar.gz" \
    | tar -xz -C "$WORK/morewaita" --strip-components=1

mkdir -p /usr/share/icons/MoreWaita
cp -a "$WORK/morewaita/index.theme" \
      "$WORK/morewaita/16x16" \
      "$WORK/morewaita/scalable" \
      "$WORK/morewaita/symbolic" \
      /usr/share/icons/MoreWaita/
cp -a "$WORK/morewaita/LICENSE" /usr/share/icons/MoreWaita/ 2>/dev/null || true
cp -a "$WORK/morewaita/AUTHORS" /usr/share/icons/MoreWaita/ 2>/dev/null || true

echo "Downloading Adwaita Colors ($ADWAITA_COMMIT)..."
curl -fsSL "https://github.com/dpejoh/Adwaita-Colors/archive/${ADWAITA_COMMIT}.tar.gz" \
    | tar -xz -C "$WORK/adwaita" --strip-components=1

cd "$WORK/adwaita"
# Installs the 10 Adwaita-<color> variants (folder/app icon recolors) globally.
bash ./setup -i -g
# Patch inheritance to MoreWaita + Adwaita and add recolored MoreWaita mimetypes.
bash ./morewaita.sh

gtk-update-icon-cache -f -t /usr/share/icons/MoreWaita || true
echo "Themes installed under /usr/share/icons:"
ls -d /usr/share/icons/MoreWaita /usr/share/icons/Adwaita-* | sort
