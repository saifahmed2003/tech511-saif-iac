# create an ec2 instance

# provide cloud provider name
provider "aws" {
    # where to create - which region
    region = var.aws_region
}

# specify resource to create ec2 instance
resource "aws_instance" "test_instance" {
 
    # which ami ID (hidden via variable.tf)
    ami = var.app_ami_id
   
    # which type of instance
    instance_type = var.instance_type
 
    # add a public ip to this instance
    associate_public_ip_address = var.associate_public_ip

    # attach EC2 key pair
    key_name = var.key_name

    # name the instance
    tags = {
        Name = var.instance_name
    }
}

resource "aws_security_group" "app_sg" {
  name        = "tech511-saif-tf-allow-port-22-3000-80"
  description = "Allow SSH, HTTP, and App port access"
  
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
    description = "Allow SSH from my IP"
  }
}  



