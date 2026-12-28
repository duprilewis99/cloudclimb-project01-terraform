terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.66"
    }
  }
}
provider "aws" {
  region = var.aws_region
}


resource "aws_s3_bucket" "lab02" {
  bucket = "${var.project_prefix}-mekhi-2026-lab02"
  tags = {
    Project = "CloudClimb-Lab02"
  }
}
# the point of this block to rerstrict the publics access to our bucket .
resource "aws_s3_bucket_public_access_block" "lab02" {
  # if we want we can use lab02 as the name because it refers to a different resource
  bucket = aws_s3_bucket.lab02.id # terraforms aws provider exposes the bucket ID as an attribute.
  # for an s3 bucket, that ID is the bucket name . aws_s3_bucket.lab02.id refers to resource above
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
  #this block also controls who can acces the bucket
}

# with versioning s3 will store previous versions allowing us to recover an older version if someone
# accidentally overwrites or deletes a file
resource "aws_s3_bucket_versioning" "lab02" {
  bucket = aws_s3_bucket.lab02.id

  #versioning settings
  versioning_configuration {
    status = "Enabled"
  }
}


#this block encrpypts and stores data, while your public access block controls who can actually access the bucket"
resource "aws_s3_bucket_server_side_encryption_configuration" "lab02" {
  bucket = aws_s3_bucket.lab02.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }

}
