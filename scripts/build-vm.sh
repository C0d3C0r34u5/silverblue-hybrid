#!/usr/bin/env bash
# Convert the published custom bootc image to a qcow2 disk for virt-manager
# using bootc-image-builder (rootful podman).
#
# Output: vm/output/qcow2/disk.qcow2
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

IMAGE="${IMAGE:-ghcr.io/c0d3c0r34u5/silverblue-hybrid:latest}"
BIB_IMAGE="${BIB_IMAGE:-quay.io/centos-bootc/bootc-image-builder:latest}"
OUT="$PWD/vm/output"
CONFIG="$PWD/vm/config.toml"

mkdir -p "$OUT"

if [ "$(id -u)" -eq 0 ]; then
    SUDO=()
elif command -v pkexec >/dev/null; then
    SUDO=(pkexec)
else
    SUDO=(sudo)
fi

# bootc-image-builder no longer pulls the source image itself.
"${SUDO[@]}" podman pull "$IMAGE"

"${SUDO[@]}" podman run --rm --privileged --pull=newer \
    --security-opt label=type:unconfined_t \
    -v /var/lib/containers/storage:/var/lib/containers/storage \
    -v "$OUT:/output" \
    -v "$CONFIG:/config.toml:ro" \
    "$BIB_IMAGE" \
    build --type qcow2 --rootfs btrfs --output /output "$IMAGE"

echo
echo "Disk image: $OUT/qcow2/disk.qcow2"
echo "Now run: ./scripts/create-vm.sh"
