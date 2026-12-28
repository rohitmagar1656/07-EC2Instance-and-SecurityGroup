# AWS Instance TYPE
variable "AWS_instance_type" {
  description = "ec2 instance type"
  type        = string
  default     = "t3.micro"
}

# aws ec2 Instance Key Pair
variable "AWS_key_pair" {
  description = "ec2 instance key pair"
  type        = string
  default     = "TerraformKey"
}

#AWS Ec2 private instance count
variable "AWS_private_instance_count" {
  description = "ec2 private instance count"
  type        = number
  default     = 1
}
