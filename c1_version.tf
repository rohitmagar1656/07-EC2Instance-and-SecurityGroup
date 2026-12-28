#Terraform Block
terraform {
  required_version = "~> v1.16"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

#provider Block
provider "aws" {
  region = var.AWS_region
}