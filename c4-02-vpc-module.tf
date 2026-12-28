#VPC Creation Module
module "VPC" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  #VPC Basic Configuration
  name = "${local.name}-${var.vpc_name}"
  cidr = var.vpc_cidr_block
  #Availability Zones
  azs             = var.vpc_availability_zones
  public_subnets  = var.vpc_public_subnets
  private_subnets = var.vpc_private_subnets
  #database Subnet Creation
  database_subnets                   = var.vpc_database_subnets
  create_database_subnet_group       = var.vpc_create_database_subnet_group
  create_database_subnet_route_table = var.vpc_create_database_subnet_route_table
  #Nat Gateway for Outbound communication Creation
  enable_nat_gateway = var.vpc_enable_nat_gateway
  single_nat_gateway = var.vpc_single_nat_gateway

  #vpc DNS Parameters
  enable_dns_hostnames = true
  enable_dns_support   = true

  #Tags for subnets
  tags     = local.common_tags
  vpc_tags = local.common_tags

  #additional tags for subnets
  public_subnet_tags = {
    type = "public subnet"
  }

  private_subnet_tags = {
    type = "private subnet"
  }

  database_subnet_tags = {
    type = "database subnet"
  }
}