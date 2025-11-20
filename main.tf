terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" { 
  region = var.region
  
}
variable "region" { default="ap-south-1" }

# Create a VPC
resource "aws_vpc" "VPC_example" {
  cidr_block = "10.0.0.0/16"
    tags = {
        Name = "example-vpc"
    }
}

resource "aws_instance" "example" {
  ami           = data.aws_ami.mydata.id
  instance_type = "t2.micro"
  tags = {
    Name = "example-instance"
  }
  
}

resource "aws_s3_bucket" "name" {
  

  
}

data "aws_ami" "mydata" {
   owners = ["099720109477"] 
   most_recent = true 
   filter { 
    name = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-20250821"] 
    } 
   }
   output "name" {
     value = aws_instance.example.public_ip
   }
