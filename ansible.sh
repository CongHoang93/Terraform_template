#!/bin/bash

IP_PUBLIC=$1

if [ -z "$IP_PUBLIC" ]; then
  echo "Usage: $0 <public_ip>"
  exit 1
fi


ansible-playbook -i /tmp/inventory ./ansible/playbook.yml -l k3s -v --extra-vars "ip_public=$IP_PUBLIC"
ansible-playbook -i /tmp/inventory ./ansible/playbook.yml -l db -v
ansible-playbook -i /tmp/inventory ./ansible/playbook.yml -l winccoa -v