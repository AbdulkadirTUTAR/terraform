terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket         = "my-tf-remote-state-bucket-akt65"
    key            = "env/dev/tf-terraform.tfstate"
    region         = "eu-north-1"
    encrypt        = true
    use_lockfile     = true #aynı anda birden fazla kişi aynı state dosyası üzerinde değişiklik yapmasın diye lock mekanizması kullanılır.
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "eu-north-1"
}

resource "aws_s3_bucket" "tf-test_state" {
  bucket = "my-tf-remote-test-kadir"
}

resource "aws_s3_bucket" "tf-test_state1" {
  bucket = "my-tf-remote-test-kadir1"
}