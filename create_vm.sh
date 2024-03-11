#/bin/bash

qemu-system-x86_64 -smp 2 -m 2G -drive file=vm_disk.img \
    -netdev user,id=net0,hostfwd=tcp:127.0.0.1:2222-:22,hostfwd=tcp::15432-:5432 -device virtio-net-pci,netdev=net0 \
    -netdev user,id=net1 -device virtio-net-pci,netdev=net1 \
    -boot d -cdrom FreeBSD-14.0-RELEASE-amd64-bootonly.iso \
    -name db01
