terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  # By default, Terraform uses a local backend (terraform.tfstate) 
  # unless a "backend" block is specified here.

  # backend "s3" {
  #   bucket         = "my-terraform-state-12345" # Replace with your bucket name
  #   key            = "dev/vpc-ec2/terraform.tfstate" # Path where state lives in S3
  #   region         = "us-east-1"
  #   encrypt        = true
  #   #dynamodb_table = "terraform-lock-table"     # Enables state locking
  # }
}

provider "aws" {
  region = var.aws_region
}
