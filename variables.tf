variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "ap-south-1"
}

variable "ami_id" {
  description = "Ubuntu AMI ID"
  type        = string
  default     = "ami-02254f23edf01d2b6"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing AWS key pair"
  type        = string
  default     = "terra-server-key"
}

variable "security_group_id" {
  description = "Existing security group ID"
  type        = string
  default     = "sg-007b9de940a8e999c"
}
