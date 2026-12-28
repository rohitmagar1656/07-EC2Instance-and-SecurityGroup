#vpc name
variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  default     = "my-vpc"
}

#VPC CIDR block
variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

#VPC Availability Zones
variable "vpc_availability_zones" {
  description = "Availability Zones for the VPC"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

#vpc public subnets
variable "vpc_public_subnets" {
  description = "Public subnets for the VPC"
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}
#vpc private subnets
variable "vpc_private_subnets" {
  description = "Private subnets for the VPC"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}
#vpc database subnets
variable "vpc_database_subnets" {
  description = "Database subnets for the VPC"
  type        = list(string)
  default     = ["10.0.21.0/24", "10.0.22.0/24"]
}
#vpc create database subnet group
variable "vpc_create_database_subnet_group" {
  description = "Create database subnet group"
  type        = bool
  default     = true
}
#vpc create database subnet route table
variable "vpc_create_database_subnet_route_table" {
  description = "Create database subnet route table"
  type        = bool
  default     = true
}
#vpc single nat gateway
variable "vpc_single_nat_gateway" {
  description = "Create single NAT gateway"
  type        = bool
  default     = true
}
#enable_nat_gateway
variable "vpc_enable_nat_gateway" {
  description = "Enable NAT gateway"
  type        = bool
  default     = true
}
