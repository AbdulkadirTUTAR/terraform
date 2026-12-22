# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_instance" "tf-instances" {
  ami                                  = "ami-0a925b514f77b3e1e"
  arn                                  = "arn:aws:ec2:eu-north-1:891579358677:instance/i-06a11f38b02b8b8b3"
  associate_public_ip_address          = true
  availability_zone                    = "eu-north-1b"
  disable_api_stop                     = false
  disable_api_termination              = false
  ebs_optimized                        = true
  force_destroy                        = false
  get_password_data                    = false
  hibernation                          = false
  host_id                              = ""
  iam_instance_profile                 = ""
  id                                   = "i-06a11f38b02b8b8b3"
  instance_initiated_shutdown_behavior = "stop"
  instance_lifecycle                   = ""
  instance_state                       = "running"
  instance_type                        = "t3.micro"
  ipv6_address_count                   = 0
  ipv6_addresses                       = []
  key_name                             = "Abdulkadiraws"
  monitoring                           = false
  outpost_arn                          = ""
  password_data                        = ""
  placement_group                      = ""
  placement_group_id                   = ""
  placement_partition_number           = 0
  primary_network_interface_id         = "eni-0062059894256e634"
  private_dns                          = "ip-172-31-40-131.eu-north-1.compute.internal"
  private_ip                           = "172.31.40.131"
  public_dns                           = "ec2-13-48-195-79.eu-north-1.compute.amazonaws.com"
  public_ip                            = "13.48.195.79"
  region                               = "eu-north-1"
  secondary_private_ips                = []
  security_groups                      = ["ssh_http"]
  source_dest_check                    = true
  spot_instance_request_id             = ""
  subnet_id                            = "subnet-06f4641c33c3646b5"
  tags = {
    Name = "terraform-import"
  }
  tags_all = {
    Name = "terraform-import"
  }
  tenancy                     = "default"
  user_data                   = null
  user_data_replace_on_change = null
  volume_tags                 = null
  vpc_security_group_ids      = ["sg-080e7766200545c2a"]
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }
  cpu_options {
    amd_sev_snp           = ""
    core_count            = 1
    nested_virtualization = ""
    threads_per_core      = 2
  }
  credit_specification {
    cpu_credits = "unlimited"
  }
  enclave_options {
    enabled = false
  }
  maintenance_options {
    auto_recovery = "default"
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }
  primary_network_interface {
    delete_on_termination = true
    network_interface_id  = "eni-0062059894256e634"
  }
  private_dns_name_options {
    enable_resource_name_dns_a_record    = true
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }
  root_block_device {
    delete_on_termination = true
    device_name           = "/dev/xvda"
    encrypted             = false
    iops                  = 3000
    kms_key_id            = ""
    tags                  = {}
    tags_all              = {}
    throughput            = 125
    volume_id             = "vol-05efb5fe16b6d157b"
    volume_size           = 8
    volume_type           = "gp3"
  }
}
