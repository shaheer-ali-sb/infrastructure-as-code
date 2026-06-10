variable "aws_region" {
  default = "ap-south-1"
}

variable "db_username" {}

variable "db_password" {}
variable "key_name" {}

variable "vpc_id" {
  description = "VPC where resources will be created"
}

variable "subnet_ids" {
  description = "Subnets for RDS DB subnet group"
  type        = list(string)
}
