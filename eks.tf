module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.8.5"

  cluster_name    = var.cluster_name
  cluster_version = "1.33"

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  enable_irsa = true
  create_cloudwatch_log_group = false
  cluster_endpoint_public_access = true

  eks_managed_node_groups = {
  default = {
    instance_types = ["t3.large"]

    min_size     = 1
    max_size     = 3
    desired_size = 2

    disk_size = 100

    tags = {
      Owner       = "Akhil Sabbisetty"
      Environment = "non-prod"
      Project     = "shoe"
    }
  }
}

}