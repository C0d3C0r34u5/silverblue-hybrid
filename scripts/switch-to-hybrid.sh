#!/usr/bin/env bash
# Switch a Fedora Silverblue 45 install (or other bootc-capable Fedora Atomic
# install) to the signed silverblue-hybrid image.
#
# Run the script twice with a reboot in between:
#   Pass 1 (from stock Silverblue): stages an unsigned switch so the image's
#          cosign signing policy gets installed; reboot.
#   Pass 2 (now running the custom image): stages a signed switch with
#          --enforce-container-sigpolicy; reboot.
#
# After that, update with: sudo bootc upgrade && sudo systemctl reboot
#
# Usage: ./switch-to-hybrid.sh [--yes]
set -euo pipefail

IMAGE="${IMAGE:-ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest}"
MARKER="/etc/silverblue-hybrid"
STATE_DIR="/var/lib/silverblue-hybrid"
STATE_FILE="$STATE_DIR/signed"
ASSUME_YES=0

for arg in "$@"; do
    case "$arg" in
        -y|--yes) ASSUME_YES=1 ;;
        -h|--help) sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "Unknown option: $arg" >&2; exit 2 ;;
    esac
done

if ! command -v bootc >/dev/null 2>&1; then
    echo "Error: bootc is not installed. Use Fedora Silverblue 44/45 or a bootc-capable image." >&2
    exit 1
fi

if [ "$(id -u)" -eq 0 ]; then
    SUDO=()
else
    SUDO=(sudo)
fi

confirm() {
    local prompt="$1"
    if [ "$ASSUME_YES" -eq 1 ]; then
        return 0
    fi
    read -r -p "$prompt [y/N] " reply
    [[ "$reply" =~ ^[Yy]$ ]]
}

echo "Image: $IMAGE"
echo
echo "Current bootc status:"
"${SUDO[@]}" bootc status || true
echo

if [ ! -f "$MARKER" ]; then
    echo "=== Step 1 of 2: switch to silverblue-hybrid (unsigned) ==="
    echo "This installs the image's signing policy. A reboot is required; then"
    echo "run this script again to switch to the signature-enforced image."
    echo
    if ! confirm "Stage the unsigned switch now?"; then
        echo "Aborted."
        exit 1
    fi
    "${SUDO[@]}" bootc switch "$IMAGE"
    echo
    echo "Unsigned switch staged."
    if confirm "Reboot now?"; then
        "${SUDO[@]}" systemctl reboot
    else
        echo "Reboot when ready, then run this script again."
    fi
    exit 0
fi

if [ -f "$STATE_FILE" ]; then
    echo "silverblue-hybrid is already configured with signature enforcement."
    echo "If you just staged the signed switch, reboot now; otherwise update with:"
    echo "  sudo bootc upgrade && sudo systemctl reboot"
    exit 0
fi

echo "=== Step 2 of 2: enforce signed image verification ==="
echo "This switches to the same image but requires a valid cosign signature"
echo "from the silverblue-hybrid key for all future pulls/upgrades."
echo
if ! confirm "Stage the signed switch now?"; then
    echo "Aborted."
    exit 1
fi
"${SUDO[@]}" bootc switch --enforce-container-sigpolicy "$IMAGE"
"${SUDO[@]}" install -d -m 0755 "$STATE_DIR"
"${SUDO[@]}" touch "$STATE_FILE"
echo
echo "Signed switch staged."
if confirm "Reboot now?"; then
    "${SUDO[@]}" systemctl reboot
else
    echo "Reboot when ready. After rebooting, update with: sudo bootc upgrade"
fi
