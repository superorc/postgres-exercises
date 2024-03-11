
### Prepare VM

Download FreeBSD iso to current dirrectory

    wget https://download.freebsd.org/releases/amd64/amd64/ISO-IMAGES/14.0/FreeBSD-14.0-RELEASE-amd64-bootonly.iso.xz && xz --decompress FreeBSD-14.0-RELEASE-amd64-bootonly.iso.xz

Create disk

    qemu-img create -f qcow2 vm_disk.img 10G

Create VM, then follow installation of FreeBSD
Allow ssh root login with password (insecure), install python3

    ./create_vm.sh

    # pkg update && pkg install python3
    # ln -s /usr/local/bin/python3.9 /usr/local/bin/python

Start VM

    ./start_vm.sh


Check Ansible connection to VM

    $ ansible -i inventory databases -m ping --ask-pass -v


### Install PostgreSQL

    $ ansible-playbook -i inventory install_postgresql.yml --ask-pass -v