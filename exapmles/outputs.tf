output "MyEC2Instance_name" {
  description = "The name of the EC2 instance"
  value       = module.ec2-instance.name
  
}

output "MyEC2Instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = module.ec2-instance.public_ip
  
}
