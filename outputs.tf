output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.my_instance.id
}

output "public_ip" {
  description = "Public IP address of EC2"
  value       = aws_instance.my_instance.public_ip
}

output "public_dns" {
  description = "Public DNS of EC2"
  value       = aws_instance.my_instance.public_dns
}

output "availability_zone" {
  description = "Availability Zone of EC2"
  value       = aws_instance.my_instance.availability_zone
}
