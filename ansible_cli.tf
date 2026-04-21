resource "time_sleep" "wait_180_seconds" {
  depends_on = [
    module.bastion_host,
    module.k3s_master1,
    module.k3s_master2,
    module.k3s_master3,
    module.k3s_worker1,
    module.k3s_worker2,
    module.postgresql_db1,
    module.postgresql_db2
  ]

  create_duration = "180s"
}



resource "null_resource" "run_ansible" {
  provisioner "local-exec" {
    # command = <<EOT
    #   ansible-playbook -i ${local_file.inventory.filename} /tmp/playbook.yml
    # EOT
    # interpreter = ["/bin/bash", "-c"]
    command = "bash ./ansible.sh ${module.bastion_host.public_ip}"
  }
  # Add triggers to detect changes to ansible.sh
  triggers = {
    script_checksum = filemd5("./ansible.sh")
  }
  # Make this resource depend on the inventory file creation
  depends_on = [
    time_sleep.wait_180_seconds,
    module.bastion_host,
    module.k3s_master1,
    module.k3s_master2,
    module.k3s_master3,
    module.k3s_worker1,
    module.k3s_worker2,
    # module.wccoa_host1,
    module.postgresql_db1,
    module.postgresql_db2
  ]
}



