module "Private_bastion_security-group" {
  source      = "terraform-aws-modules/security-group/aws"
  version     = "6.0.0"
  name        = "Private_bastion_security-group"
  description = "Security group for Private Bastion with HTTP & SSH open for Entier VPC  access for everyone egress ports are open for all traffic"
  vpc_id      = module.VPC.vpc_id
  #ingress rules & CIDR blocksC
  ingress_rules = {
    ssh = {
      cidr_ipv4   = module.VPC.vpc_cidr_block
      from_port   = 22
      to_port     = 22
      ip_protocol = "tcp"
    }

    http = {
      cidr_ipv4   = module.VPC.vpc_cidr_block
      from_port   = 80
      to_port     = 80
      ip_protocol = "tcp"
    }
  }
  egress_rules = {
    all_traffic = {
      cidr_ipv4   = "0.0.0.0/0"
      ip_protocol = "-1"
    }
  }
  tags = local.common_tags
}
