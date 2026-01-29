# AWS Multi-Environment Terraform Project
This project manages a modular AWS infrastructure across Dev, Test, and Prod environments. It uses reusable modules to deploy a VPC and an EC2 instance (Ubuntu 24.04 LTS) with remote state management.


## 1. Pre-Requisites (One-Time Setup)
 Terraform requires an S3 bucket for state storage and a DynamoDB table for state locking to prevent concurrent deployments. Run these AWS CLI commands once:
  
  ### Create S3 Bucket with Versioning

  * aws s3api create-bucket \
    --bucket terraform-backend-setup-1187 \
    --region us-east-1

  * aws s3api put-bucket-versioning \
    --bucket terraform-backend-setup-1187 \
    --versioning-configuration Status=Enabled

  ### Create DynamoDB Table for Locking
  *   aws dynamodb create-table \
    --table-name terraform-state-lock \
    --attribute-definitions AttributeName=LockID,AttributeType=S \
    --key-schema AttributeName=LockID,KeyType=HASH \
    --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5 \
    --region us-east-1

## 2. Manual Deployment
 To manage an individual environment:
  * Navigate to the directory: cd environments/dev
  * Initialize: terraform init -backend-config=backend.conf
  * Plan: terraform plan
  * Apply: terraform apply -auto-approve

## 3. Automation Scripts to create all at once
  * cd /scripts
  * chmod +x recreate_all.sh
  * ./recreate_all.sh

## 4. Destroy All Environments
  * cd /scripts
  * chmod +x destroy_all.sh
  * ./destroy_all.sh

## 5. Architecture & Safeguards
  * DRY Modules: Both VPC and EC2 logic are defined once in modules/ and reused via variables.
  * Automatic AMI Lookup: Uses a data source to find the official Ubuntu 24.04 AMI dynamically.
  * Standardized Tagging: Every resource is automatically tagged with Project, Environment, and ManagedBy.
  * Git Security: The .gitignore ensures that local state, binaries, and .tfvars files are never committed