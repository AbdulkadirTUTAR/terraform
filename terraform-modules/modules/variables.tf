variable "aws_region" {
  default     = "eu-north-1"
}

variable "vpc_cidr_block" {
  default     = "10.0.0.0/16"
  description = "The CIDR block for the VPC"
}

variable "environment" {
  description = "Enter a value for the environment variable"
}

variable "subnet_cidr_block" {
  default     = "10.0.1.0/24"
  description = "The CIDR block for the subnet"
}

variable "private_subnet_cidr_block" {
  default     = "10.0.2.0/24"
  description = "The CIDR block for the private subnet"
}