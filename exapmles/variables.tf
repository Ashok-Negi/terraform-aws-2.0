variable "instance_type" {
  description = "Type of the EC2 instance"
  type        = string
  default = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default = "mi-00188f6b9773c92af" # Example AMI ID
}
variable "subnet_id" {
  description = "Subnet ID for the EC2 instance"
  type        = string
}