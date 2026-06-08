module "vpc" { # Changed from "aws-vpc" to "vpc" to match eks.tf
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.1.0"

  name = "rdgm-prod-vpc"
  cidr = var.vpc_cidr

  azs             = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true

  # Correct parameter names for subnet tracking
  public_subnet_tags = {
    "kubernetes.io/role/elb"                      = "1"
    "kubernetes.io/cluster/rdgm-prod-eks-cluster" = "shared"
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb"             = "1"
    "kubernetes.io/cluster/rdgm-prod-eks-cluster" = "shared"
  }

  tags = {
    Environment = var.environment
    Project     = "RoyalDigitalMart"
  }
}
