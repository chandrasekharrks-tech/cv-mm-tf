module "network" {
  region = aws_region
  source     = "./modules/vpc"
  vpc_name   = var.vpc_name
  vpc_cidr   = "10.0.0.0/16"
  # Remove the 'region' line if you aren't using it inside the VPC logic
}

# module "compute" {
#   source        = "./modules/ec2"
#   instance_name = "web-server"
#   # Passing the output from the VPC module to the EC2 module
#   subnet_id     = module.network.public_subnets[0] 
# }


/*

# S3 Bucket to store the state
resource "aws_s3_bucket" "terraform_state" {
  bucket        = "my-unique-tf-state-bucket-2025" # Change this!
  force_destroy = false # Prevent accidental deletion
}

# Enable Versioning (Crucial for state recovery)
resource "aws_s3_bucket_versioning" "enabled" {
  bucket = aws_s3_bucket.terraform_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

*/