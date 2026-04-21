[bastion]
${bastion_ip}

[private]
%{ for ip in private_ips ~}
${ip}
%{ endfor ~}

[db]
${db_private_ips[0]} postgresql_role=primary
${db_private_ips[1]} postgresql_role=replica

[k3s]
${k3s_private_ips[0]} k3s_role=master1 ansible_host=${k3s_private_ips[0]}
${k3s_private_ips[1]} k3s_role=master2 ansible_host=${k3s_private_ips[1]}
${k3s_private_ips[2]} k3s_role=master3 ansible_host=${k3s_private_ips[2]}
${k3s_private_ips[3]} k3s_role=worker1 ansible_host=${k3s_private_ips[3]}
${k3s_private_ips[3]} k3s_role=worker2 ansible_host=${k3s_private_ips[4]}

[all:vars]
ansible_user=ec2-user
ansible_ssh_private_key_file=/tmp/wht-dev-keypem.pem
ansible_ssh_common_args=-o ProxyCommand="ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -i /tmp/wht-dev-keypem.pem -W %h:%p ec2-user@${bastion_ip}" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null


