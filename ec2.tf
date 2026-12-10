#key pair login

resource "aws_key_pair" "my_key" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}

#VPC & Security group

resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_group" {

  name        = "automate-sg"
  description = "this will add a terrraform generated security group"
  vpc_id      = aws_default_vpc.default.id #interpolation

  #inbound rules 

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH Open"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP Open"
  }

  #OUTBOUNF RULES
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "can be accessible to all port on internet"
  }

  tags = {
    Name = "automate-sg"
  }

}

#EC2 Instance

resource "aws_instance" "my_instance" {
  key_name               = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.my_security_group.id]
  instance_type          = "t3.micro"
  ami                    = "ami-02254f23edf01d2b6" # ubuntu

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name = "TF-EC2-Automate"
  }

}