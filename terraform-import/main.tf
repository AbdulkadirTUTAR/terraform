terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "eu-north-1"
}

resource "aws_instance" "tf-instances" {
  ami           = "ami-0a925b514f77b3e1e"
  instance_type = "t3.micro"
  key_name      = "Abdulkadiraws"
  tags = {
    Name = "terraform-import"
  }
}

import {
  to = aws_instance.example
  id = "i-0d783f4cdae5f40d8"
}