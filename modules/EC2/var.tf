variable "name" {
  description = "Name of the EC2 instance"
  type        = string
}

variable "ami_id" {
  description = "AMI ID to use for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "Instance type for the EC2 instance"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID to launch the EC2 instance in"
  type        = string
}

variable "private_ip" {
  description = "Subnet ID to launch the EC2 instance in"
  type        = string
}

variable "security_group_ids" {
  description = "List of Security Group IDs to attach to the instance"
  type        = list(string)
}

variable "key_name" {
  description = "Key pair name to allow SSH access"
  type        = string
}

variable "tags" {
  description = "Tags to associate with the EC2 instance"
  type        = map(string)
}

variable "volume_size" {
  description = "EC2 ebs volume size"
  type        = number
}