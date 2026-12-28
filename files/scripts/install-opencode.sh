#!/usr/bin/env bash
# Install OpenCode CLI system-wide in the image using the official installer.
set -euo pipefail

export HOME=/root
curl -fsSL https://opencode.ai/install | bash
install -Dm755 /root/.opencode/bin/opencode /usr/local/bin/opencode
rm -rf /root/.opencode /root/.bashrc /root/.zshrc 2>/dev/null || true
/usr/local/bin/opencode --version
