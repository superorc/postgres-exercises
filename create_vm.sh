#/bin/bash

# create disks

MAIN_DISK="vm_disk.img"
PG_DATA_DISK="pgdata_disk.img"

# create disk for system
if [ ! -e "$MAIN_DISK" ]; then
    qemu-img create -f qcow2 $MAIN_DISK 10G
else
    echo "$MAIN_DISK exists"
fi

# create disk pg_data
if [ ! -e "$PG_DATA_DISK" ]; then
    qemu-img create -f qcow2 $PG_DATA_DISK 2G
else
    echo "$PG_DATA_DISK exists"
fi


# download FreeBSD-14.0-RELEASE-amd64-bootonly.iso
ISO_FILE=FreeBSD-14.0-RELEASE-amd64-bootonly.iso
if [ ! -e "$ISO_FILE" ]; then
    wget https://download.freebsd.org/releases/amd64/amd64/ISO-IMAGES/14.0/FreeBSD-14.0-RELEASE-amd64-bootonly.iso.xz
    xz --decompress FreeBSD-14.0-RELEASE-amd64-bootonly.iso.xz
else
    echo "$ISO_FILE exists"
fi


# create VM
qemu-system-x86_64 -smp 2 -m 2G -drive file=$MAIN_DISK \
    -netdev user,id=net0,hostfwd=tcp:127.0.0.1:2222-:22,hostfwd=tcp::15432-:5432 -device virtio-net-pci,netdev=net0 \
    -netdev user,id=net1 -device virtio-net-pci,netdev=net1 \
    -boot d -cdrom FreeBSD-14.0-RELEASE-amd64-bootonly.iso \
    -name db01
