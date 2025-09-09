variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "ap-south-1"

}

variable "aws_profile" {
  description = "The AWS CLI profile to use"
  type        = string
  default     = "default"

}

variable "aws_key_pair_name" {
  description = "The name of the existing AWS key pair to use for EC2 instances"
  type        = string
  default     = "mumbai-key-pair"

}

