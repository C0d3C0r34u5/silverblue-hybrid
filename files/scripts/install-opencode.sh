#!/usr/bin/env bash
# Install OpenCode CLI system-wide in the image using the official installer.
set -euo pipefail

export HOME=/root
curl -fsSL https://opencode.ai/install | bash
# /usr/local is a symlink into /var/usrlocal on Silverblue and is not part of
# the immutable image, so install into /usr/bin instead.
install -Dm755 /root/.opencode/bin/opencode /usr/bin/opencode
rm -rf /root/.opencode /root/.bashrc /root/.zshrc 2>/dev/null || true
/usr/bin/opencode --version
