provider "aws" {
  region = var.aws_region
}

# Used to build a globally-unique bucket name
data "aws_caller_identity" "current" {}

# Use the account's default VPC and subnets for RDS
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}
