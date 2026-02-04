output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

output "instance_private_ip" {
  description = "The private IP address of the instance"
  value       = aws_instance.app_server.private_ip
}
