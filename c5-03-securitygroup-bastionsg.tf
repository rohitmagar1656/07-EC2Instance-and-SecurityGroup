module "Public_bastion_security-group" {
  source      = "terraform-aws-modules/security-group/aws"
  version     = "6.0.0"
  name        = "Public_bastion_security-group"
  description = "Security group for Public Bastion with SSH access for everyone egress ports are open for all traffic"
  vpc_id      = module.VPC.vpc_id
  #ingress rules & CIDR blocksC
  ingress_rules = {
    ssh = {
      cidr_ipv4   = "0.0.0.0/0"
      from_port   = 22
      to_port     = 22
      ip_protocol = "tcp"
    }
  }

  # egress rules - all open for all traffic
  egress_rules = {
    all_traffic = {
      cidr_ipv4   = "0.0.0.0/0"
      ip_protocol = "-1"
    }
  }
  tags = local.common_tags
}
