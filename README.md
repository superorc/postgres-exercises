
### Prepare VM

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