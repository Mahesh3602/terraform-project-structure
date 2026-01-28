variable "instance_type" {
  type        = string
  description = "The type of EC2 instance (e.g., t3.micro)"
}

variable "subnet_id" {
  type        = string
  description = "The ID of the subnet to launch the instance in"
}

variable "env_name" {
  type        = string
  description = "The environment name for tagging"
}