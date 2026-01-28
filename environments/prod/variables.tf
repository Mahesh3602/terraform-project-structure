variable "env_name" {
  type        = string
  description = "Name of the environment"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR block"
}

variable "subnet_cidr" {
  type        = string
  description = "Subnet CIDR block"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}