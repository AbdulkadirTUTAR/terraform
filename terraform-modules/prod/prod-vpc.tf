module "tf-vpc" {
    source = "../modules"
    environment = "prod"
    private_subnet_cidr_block = "10.0.5.0/24"

}
output "private_subnet_cidr_block" {
    value = module.tf-vpc.private_subnet_cidr_block
}