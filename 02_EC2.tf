
module "bastion_host" {
  source             = "./modules/EC2"
  name               = "bastion-host"
  instance_type      = "t3.micro" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 20
  private_ip         = var.bastion_private_ip
  subnet_id          = module.vpc.public_subnet_ids[0]
  security_group_ids = [module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "Bastion-Host"
  }
}

module "wccoa_host1" {
  source             = "./modules/EC2"
  name               = "wccoa-host1"
  instance_type      = "t3.medium" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 40
  private_ip         = var.wccoa_host1_private_ip
  subnet_id          = module.vpc.private_app_subnet_ids[0]
  security_group_ids = [module.wccoa_sg.security_group_id,module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "wccoa-Host"
  }
}

# module "wccoa_host2" {
#   source             = "./modules/EC2"
#   name               = "wccoa-host2"
#   instance_type      = "t3.medium" 
#   ami_id             = "ami-086918d8178bfe266"
  # volume_size        = 40
  # private_ip         = var.wccoa_host2_private_ip
#   subnet_id          = module.vpc.private_app_subnet_ids[1]
#   security_group_ids = [module.wccoa_sg.security_group_id,module.bastion_sg.security_group_id]

#   key_name           = aws_key_pair.generated_key.key_name
#   tags = {
#     Name        = "wccoa-Host2"
#   }
# }

module "k3s_master1" {
  source             = "./modules/EC2"
  name               = "k3s_master1"
  instance_type      = "t3.large" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 30
  private_ip         = var.k3s_master1_private_ip
  subnet_id          = module.vpc.private_app_subnet_ids[0]
  security_group_ids = [module.k3s_sg.security_group_id,module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "k3s_master1"
  }
}

module "k3s_master2" {
  source             = "./modules/EC2"
  name               = "k3s_master2"
  instance_type      = "t3.large" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 30
  private_ip         = var.k3s_master2_private_ip
  subnet_id          = module.vpc.private_app_subnet_ids[0]
  security_group_ids = [module.k3s_sg.security_group_id,module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "k3s_master2"
  }
}

module "k3s_master3" {
  source             = "./modules/EC2"
  name               = "k3s_master3"
  instance_type      = "t3.medium" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 30
  private_ip         = var.k3s_master3_private_ip
  subnet_id          = module.vpc.private_app_subnet_ids[0]
  security_group_ids = [module.k3s_sg.security_group_id,module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "k3s_master3"
  }
}

module "k3s_worker1" {
  source             = "./modules/EC2"
  name               = "k3s_worker1"
  instance_type      = "t3.medium" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 30
  private_ip         = var.k3s_worker1_private_ip
  subnet_id          = module.vpc.private_app_subnet_ids[0]
  security_group_ids = [module.k3s_sg.security_group_id,module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "k3s_worker1"
  }
}

module "k3s_worker2" {
  source             = "./modules/EC2"
  name               = "k3s_worker2"
  instance_type      = "t3.medium" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 30
  private_ip         = var.k3s_worker2_private_ip
  subnet_id          = module.vpc.private_app_subnet_ids[0]
  security_group_ids = [module.k3s_sg.security_group_id,module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "k3s_worker2"
  }
}

module "postgresql_db1" {
  source             = "./modules/EC2"
  name               = "postgresql_db1"
  instance_type      = "t3.medium" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 60
  private_ip         = var.postgresql_db1_private_ip
  subnet_id          = module.vpc.private_db_subnet_ids[0]
  security_group_ids = [module.db_sg.security_group_id,module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "postgresql_db1"
  }
}

module "postgresql_db2" {
  source             = "./modules/EC2"
  name               = "postgresql_db2"
  instance_type      = "t3.medium" 
  ami_id             = "ami-086918d8178bfe266"
  volume_size        = 60
  private_ip         = var.postgresql_db2_private_ip  
  subnet_id          = module.vpc.private_db_subnet_ids[1]
  security_group_ids = [module.db_sg.security_group_id,module.bastion_sg.security_group_id]

  key_name           = aws_key_pair.generated_key.key_name
  tags = {
    Name        = "postgresql_db2"
  }
}



resource "local_file" "inventory" {
  content = templatefile("./inventory.tpl", {
    bastion_ip  = module.bastion_host.public_ip
    private_ips = [module.wccoa_host1.private_ip]
    db_private_ips = [module.postgresql_db1.private_ip, module.postgresql_db2.private_ip]
    k3s_private_ips = [module.k3s_master1.private_ip, module.k3s_master2.private_ip, module.k3s_master3.private_ip, module.k3s_worker1.private_ip, module.k3s_worker2.private_ip ]
    # private_ips = [module.wccoa_host1.private_ip, module.wccoa_host2.private_ip]
  })
  filename = "/tmp/inventory"
}


#    k3s_private_ips = [module.k3s_master1.private_ip, module.k3s_master2.private_ip, module.k3s_worker1.private_ip]
