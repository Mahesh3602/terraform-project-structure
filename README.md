# create bucket with versioning & table

aws s3api create-bucket \
    --bucket terraform-backend-setup-1187 \
    --region us-east-1

aws s3api put-bucket-versioning \
    --bucket terraform-backend-setup-1187 \
    --versioning-configuration Status=Enabled

aws dynamodb create-table \
    --table-name terraform-state-lock \
    --attribute-definitions AttributeName=LockID,AttributeType=S \
    --key-schema AttributeName=LockID,KeyType=HASH \
    --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5 \
    --region us-east-1
+++++++++++++++++++++++

#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

# Loop through all environment folders
for dir in environments/*; do
  if [ -d "$dir" ]; then
    echo "----------------------------------------------------"
    echo "🚀 Recreating environment in: $dir"
    echo "----------------------------------------------------"
    
    # Move into the directory
    cd "$dir"
    
    # Initialize with the specific backend config
    terraform init -backend-config=backend.conf -input=false
    
    # Apply the changes
    # -auto-approve skips the 'yes' prompt
    # -input=false prevents interactive prompts
    terraform apply -auto-approve -input=false
    
    # Move back to root for the next iteration
    cd ../..
  fi
done

echo "✅ All environments have been recreated successfully!"

++++++++++++++++++++++
    for dir in environments/*; do
  echo "Destroying $dir..."
  (cd "$dir" && terraform init -backend-config=backend.conf && terraform destroy -auto-approve)
done