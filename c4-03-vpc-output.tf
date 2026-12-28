#vpc outputs values
output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.VPC.vpc_id
}

#VPC CIDR block
output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = module.VPC.vpc_cidr_block
}

#VPC private subnets
output "vpc_private_subnets" {
  description = "The private subnets of the VPC"
  value       = module.VPC.private_subnets
}

#VPC public subnets
output "vpc_public_subnets" {
  description = "The public subnets of the VPC"
  value       = module.VPC.public_subnets
}

#VPC database subnets
output "vpc_database_subnets" {
  description = "The database subnets of the VPC"
  value       = module.VPC.database_subnets
}

#VPC NAT Gateway public IPs
output "vpc_nat_gateway_public_ips" {
  description = "The public IPs of the NAT Gateways"
  value       = module.VPC.nat_public_ips
}
#VPC AZ
output "vpc_availability_zones" {
  description = "The availability zones of the VPC"
  value       = module.VPC.azs
}
