resource "aws_vpc" "module_vpc" {
  cidr_block = var.vpc_cidr_block
  tags = {
    Name = "module_vpc-${var.environment}"
  }
}
resource "aws_subnet" "module_subnet" {
  cidr_block = var.subnet_cidr_block
  vpc_id     = aws_vpc.module_vpc.id
  tags = {
    Name = "module_subnet-${var.environment}"
  }
}

resource "aws_subnet" "private_subnet" {
  cidr_block = var.private_subnet_cidr_block
  vpc_id     = aws_vpc.module_vpc.id
  tags = {
    Name = "private_subnet-${var.environment}"
  }
}