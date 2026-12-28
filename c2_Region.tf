#input Variables
variable "AWS_region" {
  description = "ec2 region"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "environment"
  type        = string
  default     = "dev"
}

#Business Division
variable "business_division" {
  description = "business division"
  type        = string
  default     = "SAP"
}
