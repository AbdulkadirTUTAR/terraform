output "vpc_id" {
  value = aws_vpc.module_vpc.id
}

output "subnet_id" {
  value = aws_subnet.module_subnet.id
}

output "private_subnet_id" {
  value = aws_subnet.private_subnet.id
}
output "vpc-cidr" {
  value = aws_vpc.module_vpc.cidr_block
}
output "private_subnet_cidr_block" {
  value = aws_subnet.private_subnet.cidr_block
}