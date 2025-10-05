resource "aws_vpc" "vpc_terraform_test" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "vpc_terraform_test" 
    } 
}
resource "aws_subnet" "public_subnet_terraform_test1" {
    vpc_id            = aws_vpc.vpc_terraform_test.id
    cidr_block       = "10.0.0.1/24"
    availability_zone = "ap-south-1a"
    tags = {
        Name = "public_subnet_terraform_test1" 
    } 
}
resource "aws_subnet" "public_subnet_terraform_test2" {
    vpc_id            = aws_vpc.vpc_terraform_test.id
    cidr_block       = "10.0.0.2/24"
    availability_zone = "ap-south-1b"
    tags = {
        Name = "public_subnet_terraform_test2"
    }
  
}
resource "aws_internet_gateway" "igw_terraform_test" {
    vpc_id = aws_vpc.vpc_terraform_test.id
    tags = {
        Name = "igw_terraform_test" 
    } 
}
resource "aws_route_table" "public_rt_terraform_test" {
    vpc_id = aws_vpc.vpc_terraform_test.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw_terraform_test.id
    }
    tags = {
        Name = "public_rt_terraform_test" 
    }
}
resource "aws_route_table_association" "a_public_rt_terraform_test1" {
    subnet_id      = aws_subnet.public_subnet_terraform_test1.id
    route_table_id = aws_route_table.public_rt_terraform_test.id
}
resource "aws_route_table_association" "a_public_rt_terraform_test2" {
    subnet_id      = aws_subnet.public_subnet_terraform_test2.id
    route_table_id = aws_route_table.public_rt_terraform_test.id
}   
resource "aws_security_group" "sg_terraform_test" {
    name        = "sg_terraform_test"
    description = "Allow SSH and HTTP"
    vpc_id      = aws_vpc.vpc_terraform_test.id

    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }   
    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }   
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }   

    tags = {
        Name = "sg_terraform_test" 
    }
}   
