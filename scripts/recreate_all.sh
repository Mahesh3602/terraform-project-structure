#!/bin/bash
set -e
for dir in environments/*; do
  if [ -d "$dir" ]; then
    echo "🚀 Recreating environment in: $dir"
    cd "$dir"
    terraform init -backend-config=backend.conf -input=false
    terraform apply -auto-approve -input=false
    cd ../..
  fi
done