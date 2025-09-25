#!/bin/bash
dnf install ansible -y
cd /tmp
git clone https://github.com/Lakshman265055/expense_ansible.git
cd expense_ansible
ansible-playbook -i inventory.ini mysql.yaml
ansible-playbook -i inventory.ini backend.yaml
ansible-playbook -i inventory.ini frontend.yaml
