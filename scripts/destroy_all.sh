for dir in environments/*; do
  echo "🔥 Destroying $dir..."
  (cd "$dir" && terraform init -backend-config=backend.conf && terraform destroy -auto-approve)
done