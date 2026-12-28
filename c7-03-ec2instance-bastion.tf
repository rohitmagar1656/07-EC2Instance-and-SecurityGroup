module "ec2_Public_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"

  name          = "${var.environment}-Bastion"
  ami           = data.aws_ami.Amazon_Linux_2.id
  instance_type = var.AWS_instance_type
  key_name      = var.AWS_key_pair
  #monitoring    = true
  subnet_id              = module.VPC.public_subnets[0]
  vpc_security_group_ids = [module.Public_bastion_security-group.id]
  tags                   = local.common_tags
}

