variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  type        = string
  description = "IP range network (VPC) ke liye"
  default     = "10.0.0.0/16"
}

variable "environment" {
  type        = string
  description = "Environment ka naam jaise dev, stage, ya prod"
  default     = "production"
}