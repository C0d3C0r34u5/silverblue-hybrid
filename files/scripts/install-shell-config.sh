#!/usr/bin/env bash
# Build-time font cache + compile the Hack Nerd Font monospace schema override.
set -euo pipefail

fc-cache -f /usr/share/fonts/HackNerdFont
glib-compile-schemas /usr/share/glib-2.0/schemas
