output "name" {
    description = "The name of the EC2 instance"
    value       = aws_instance.MyEC2Instance.id
}

output "public_ip" {
    description = "The public IP address of the EC2 instance"
    value       = aws_instance.MyEC2Instance.public_ip
  
}