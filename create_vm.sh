#/bin/bash
set -e

# create disks
MAIN_DISK="vm_disk.img"
MAIN_DISK_SIZE="10G"

# zfs pool for pgdata dir
PG_DATA_DISK1="pgdata_disk1.img"
PG_DATA_DISK2="pgdata_disk2.img"
PG_DATA_DISK3="pgdata_disk3.img"
PG_DATA_DISK_SIZE="2G"


create_disk_if_not_exists() {
    local disk_path="$1"
    local disk_size="$2"
    
    if [ ! -f "$disk_path" ]; then
        qemu-img create -f qcow2 "$disk_path" "$disk_size"
        echo "Disk $disk_path created."
    else
        echo "Disk $disk_path already exists."
    fi
}

create_disk_if_not_exists $MAIN_DISK $MAIN_DISK_SIZE
create_disk_if_not_exists $PG_DATA_DISK1 $PG_DATA_DISK_SIZE
create_disk_if_not_exists $PG_DATA_DISK2 $PG_DATA_DISK_SIZE
create_disk_if_not_exists $PG_DATA_DISK3 $PG_DATA_DISK_SIZE


# download FreeBSD-14.0-RELEASE-amd64-bootonly.iso
ISO_FILE=FreeBSD-14.2-RELEASE-amd64-bootonly.iso
if [ ! -f "$ISO_FILE" ]; then
    wget https://download.freebsd.org/releases/amd64/amd64/ISO-IMAGES/14.2/FreeBSD-14.2-RELEASE-amd64-bootonly.iso.xz
    xz --decompress FreeBSD-14.2-RELEASE-amd64-bootonly.iso.xz
else
    echo "$ISO_FILE exists"
fi

# create VM
qemu-system-x86_64 -smp 2 -m 2G -drive file=$MAIN_DISK \
    -netdev user,id=net0,hostfwd=tcp:127.0.0.1:2222-:22,hostfwd=tcp::15432-:5432 -device virtio-net-pci,netdev=net0 \
    -netdev user,id=net1 -device virtio-net-pci,netdev=net1 \
    -boot d -cdrom FreeBSD-14.2-RELEASE-amd64-bootonly.iso \
    -name db01
