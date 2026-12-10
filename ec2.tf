resource "aws_instance" "my_instance" {

  ami           = var.ami_id
  instance_type = var.instance_type

  key_name               = var.key_name
  vpc_security_group_ids = [var.security_group_id]

  user_data = file("install_nginx.sh")

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name = "Terraform-Server"
  }

}
