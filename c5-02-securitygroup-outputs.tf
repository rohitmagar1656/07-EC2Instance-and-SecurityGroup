#Public Bastion Security Group ID
output "Public_bastion_security-group_id" {
  description = "The ID of the security group"
  value       = module.Public_bastion_security-group.id
}
#public Bastion Security Group VPC ID
output "Public_bastion_security-group_vpc_id" {
  description = "The VPC ID of the security group"
  value       = module.Public_bastion_security-group.vpc_id
}
#public Bastion Security Group Name
output "Public_bastion_security-group_name" {
  description = "The name of the security group"
  value       = module.Public_bastion_security-group.name
}
#Private Bastion Security Group ID
output "Private_bastion_security-group_id" {
  description = "The ID of the security group"
  value       = module.Private_bastion_security-group.id
}
#Private Bastion Security Group VPC ID
output "Private_bastion_security-group_vpc_id" {
  description = "The VPC ID of the security group"
  value       = module.Private_bastion_security-group.vpc_id
}
#Private Bastion Security Group Name
output "Private_bastion_security-group_name" {
  description = "The name of the security group"
  value       = module.Private_bastion_security-group.name
}