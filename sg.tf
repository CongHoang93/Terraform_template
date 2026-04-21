module "bastion_sg" {
  source      = "./modules/SG"
  name        = "bastion-sg"
  description = "Bastion host security group"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 6443
      to_port     = 6443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

module "haproxy_sg" {
  source      = "./modules/SG"
  name        = "haproxy-sg"
  description = "haproxy security group"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}


module "k3s_sg" {
  source      = "./modules/SG"
  name        = "k3s-sg"
  description = "K3s security group"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      from_port   = 6443
      to_port     = 6443
      protocol    = "tcp"
      cidr_blocks = [var.application1_subnet_cidr, var.application2_subnet_cidr]
    },{
      from_port   = 9878
      to_port     = 9879
      protocol    = "tcp"
      cidr_blocks = [var.application1_subnet_cidr, var.application2_subnet_cidr]
    },
    {
      from_port   = 10250
      to_port     = 10252
      protocol    = "tcp"
      cidr_blocks = [var.application1_subnet_cidr, var.application2_subnet_cidr]
    },
    {
      from_port   = 2379
      to_port     = 2380
      protocol    = "tcp"
      cidr_blocks = [var.application1_subnet_cidr, var.application2_subnet_cidr]
    },
    {
      from_port   = 30000
      to_port     = 32767
      protocol    = "tcp"
      cidr_blocks = [var.application1_subnet_cidr, var.application2_subnet_cidr]
    },
    {
      from_port   = 8472
      to_port     = 8472
      protocol    = "udp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

module "wccoa_sg" {
  source      = "./modules/SG"
  name        = "wccoa-sg"
  description = "wccoa security group"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      from_port   = 0
      to_port     = 32767 #open wccoa service port, replace this value late because it depend on developer
      protocol    = "tcp"
      cidr_blocks = [var.application1_subnet_cidr, var.application2_subnet_cidr]
    }
  ]
}

module "db_sg" {
  source      = "./modules/SG"
  name        = "db-sg"
  description = "db security group"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      from_port   = 5432
      to_port     = 5432
      protocol    = "tcp"
      cidr_blocks = [var.vpc_cidr, var.application1_subnet_cidr, var.application2_subnet_cidr, var.db1_subnet_cidr, var.db2_subnet_cidr]
    }
  ]
}