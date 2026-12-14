terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

variable "ec2_type" {
  default     = "t3.micro"
}
variable "key_name" {
  default     = "Abdulkadiraws"
}
locals {
  mytag = "tf-02"
}

data "aws_ami" "tf-ami" {
  most_recent = true
  owners      = ["self"] # Amazon

  filter {
    name   = "name"
    values = ["my_tf*"]
  }


}

resource "aws_instance" "tf-02" {
  ami           = data.aws_ami.tf-ami.id
  instance_type = var.ec2_type
  key_name      = var.key_name
  tags = {
    Name = "${local.mytag}-tf-session-3"
  }
}
