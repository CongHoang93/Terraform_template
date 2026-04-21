resource "tls_private_key" "this" {
  algorithm = "RSA"   # RSA algorithm
  rsa_bits  = 2048    # Key length (2048 bits)
}

resource "aws_key_pair" "generated_key" {
  key_name   = "wht-dev-keypem"
  public_key = tls_private_key.this.public_key_openssh
}



resource "local_file" "private_key" {
  content  = tls_private_key.this.private_key_pem
  filename = "/tmp/wht-dev-keypem.pem" 
  file_permission = "0400"
}
