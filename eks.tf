module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "19.21.0" # Latest stable version for module parameters

  cluster_name    = "rdgm-prod-eks-cluster"
  cluster_version = "1.31" # Stable Kubernetes version as specified

  # Public endpoint open rakh rahe hain taaki GitHub Actions aur aapka laptop access kar sake
  cluster_endpoint_public_access = true

  # Networking linking - humne apne vpc module se directly attach kar diya
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets # Workers safe zone me rahenge

  # Dynamic OIDC setup (Security identity provider authentication active)
  enable_irsa = true

  # EKS Managed Node Groups Config (Hamare Delivery Trucks)
  eks_managed_node_groups = {
    rdgm_worker_nodes = {
      min_size     = 3
      max_size     = 10 # Cluster autoscaling ceiling
      desired_size = 3

      instance_types = ["c7i-flex.large"]
      capacity_type  = "ON_DEMAND"

      # Node groups ke liye IAM aur system configs standard template block
      labels = {
        Environment = var.environment
        Project     = "RoyalDigitalMart"
        Role        = "worker"
      }

      tags = {
        "k8s.io/cluster-autoscaler/enabled"               = "true"
        "k8s.io/cluster-autoscaler/rdgm-prod-eks-cluster" = "owned"
      }
    }
  }

  tags = {
    Environment = var.environment
    Project     = "RoyalDigitalMart"
  }
}
