module "ec2-instance" {
  source = "../modules/ec2-instance"

  instance_type = var.instance_type
  ami_id        = var.ami_id # Example AMI ID
  subnet_id     = var.subnet_id
  //key_name      = "my-key-pair"

  //tags = {
    //Name = "MyEC2Instance"
  //}
  
}