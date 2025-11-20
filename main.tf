# main.tf
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Example: Define a VPC module
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr_block = var.vpc_cidr_block
  public_subnets = var.public_subnets
  private_subnets = var.private_subnets
}

# Example: Define an S3 bucket
resource "aws_s3_bucket" "example_bucket" {
  bucket = var.s3_bucket_name
  acl    = "private"

  tags = {
    Environment = var.environment
  }
}
