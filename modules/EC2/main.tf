resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  private_ip    = var.private_ip

  vpc_security_group_ids = var.security_group_ids
  key_name               = var.key_name

  root_block_device {
    # iops = "gp3" # io1,io2 or gp3
    volume_size = var.volume_size
    volume_type = "gp3" #Valid values include standard, gp2, gp3, io1, io2, sc1, or st1
    throughput  = 125
  }

  tags = var.tags
}


