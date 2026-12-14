provider "aws" {
  region = "eu-north-1"
}

resource "aws_s3_bucket" "tf-remote_state" {
  bucket = "my-tf-remote-state-bucket-akt65"
  
  force_destroy = true
}


resource "aws_s3_bucket_versioning" "tf-remote-state-versioning" {
  bucket = aws_s3_bucket.tf-remote_state.id
  versioning_configuration {
    status = "Enabled"
  }
}