# 1. Setup the Backend
terraform {
  backend "s3" {}
}
# 1. Setup the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# 2. Call the VPC Module
module "vpc" {
  source      = "../../modules/vpc"
  env_name    = var.env_name
  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
}

# 3. Call the EC2 Module
module "ec2" {
  source        = "../../modules/ec2"
  env_name      = var.env_name
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_id # Using the output from the VPC module!
}

