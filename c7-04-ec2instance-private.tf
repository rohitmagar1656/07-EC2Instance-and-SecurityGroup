module "ec2_Private_instance" {
  depends_on = [module.vpc]
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"

  name          = "${var.environment}-PrivateHost"
  instance_type = var.AWS_instance_type
  ami           = data.aws_ami.Amazon_Linux_2.id
  key_name      = var.AWS_key_pair
  user_data     = file("${path.module}/app1-install.sh")
  #monitoring    = true
  vpc_security_group_ids = [module.Private_bastion_security-group.id]
  subnet_id              = element(module.VPC.private_subnets, tonumber(count.index))
  count                  = var.AWS_private_instance_count
  tags                   = local.common_tags
}