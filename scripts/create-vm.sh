#!/usr/bin/env bash
# Create (and optionally start) a libvirt VM from vm/output/qcow2/disk.qcow2.
# Login: brett / silverblue (see vm/config.toml).
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

URI="qemu:///system"
NAME="${NAME:-silverblue-hybrid}"
DISK_SRC="$PWD/vm/output/qcow2/disk.qcow2"
DISK_DST="/var/lib/libvirt/images/${NAME}.qcow2"
RAM_MB="${RAM_MB:-4096}"
VCPUS="${VCPUS:-4}"
START="${START:-0}"

if [ ! -f "$DISK_SRC" ]; then
    echo "Missing $DISK_SRC; run ./scripts/build-vm.sh first." >&2
    exit 1
fi

if command -v pkexec >/dev/null; then
    SUDO=(pkexec)
else
    SUDO=(sudo)
fi

if virsh -c "$URI" dominfo "$NAME" >/dev/null 2>&1; then
    echo "Domain '$NAME' already exists. Remove it with: virsh -c $URI undefine --nvram $NAME" >&2
    exit 1
fi

# Copy disk into libvirt's images directory (qemu needs access outside /home)
"${SUDO[@]}" install -m 600 -o qemu -g qemu "$DISK_SRC" "$DISK_DST"

ARGS=(
    --connect "$URI"
    --name "$NAME"
    --memory "$RAM_MB"
    --vcpus "$VCPUS"
    --cpu host-passthrough
    --machine q35
    --boot uefi
    --osinfo fedora-unknown
    --disk "path=$DISK_DST,format=qcow2,bus=virtio"
    --network "network=default,model=virtio"
    --graphics "spice,listen=127.0.0.1"
    --video virtio
    --sound none
    --print-xml
)

virt-install "${ARGS[@]}" > "/tmp/${NAME}.xml"
virsh -c "$URI" define "/tmp/${NAME}.xml"

if [ "$START" = "1" ]; then
    virsh -c "$URI" start "$NAME"
    echo "Started '$NAME'."
else
    echo "Defined '$NAME' (stopped)."
fi
echo "Start/open it with: virsh -c $URI start $NAME && virt-viewer -c $URI $NAME"
echo "Or open virt-manager (QEMU/KVM system connection)."
echo "Console login: brett / silverblue"
