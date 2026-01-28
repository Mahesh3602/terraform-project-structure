variable "vpc_cidr" {
  type        = string
  description = "The IPv4 CIDR block for the VPC"
}

variable "subnet_cidr" {
  type        = string
  description = "The IP range for the specific subnet"
}

variable "env_name" {
  type        = string
  description = "The name of the environment (e.g., dev, test, prod)"
}