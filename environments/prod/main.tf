terraform {
  required_version = ">= 1.9.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.50"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.13"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Data source to fetch auth token for EKS cluster connection
data "aws_eks_cluster_auth" "cluster" {
  name = module.eks.cluster_name
}

provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
    token                  = data.aws_eks_cluster_auth.cluster.token
  }
}

locals {
  tags = {
    Environment = var.environment
    Platform    = "LMOps"
    ManagedBy   = "Terraform"
  }
}

module "networking" {
  source               = "../../modules/networking"
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  tags                 = locals.tags
}

module "security" {
  source      = "../../modules/security"
  environment = var.environment
  vpc_id      = module.networking.vpc_id
  vpc_cidr    = module.networking.vpc_cidr_block
  tags        = locals.tags
}

module "iam" {
  source            = "../../modules/iam"
  environment       = var.environment
  eks_cluster_name  = "${var.environment}-eks"
  oidc_provider_url = module.eks.oidc_provider_url
  oidc_provider_arn = module.eks.oidc_provider_arn
  tags              = locals.tags
}

module "kms" {
  source      = "../../modules/kms"
  environment = var.environment
  tags        = locals.tags
}

module "s3" {
  source      = "../../modules/s3"
  environment = var.environment
  kms_key_arn = module.kms.key_arn
  tags        = locals.tags
}

module "ecr" {
  source      = "../../modules/ecr"
  environment = var.environment
  tags        = locals.tags
}

module "eks" {
  source             = "../../modules/eks"
  environment        = var.environment
  vpc_id             = module.networking.vpc_id
  subnet_ids         = module.networking.private_subnets
  cluster_role_arn   = module.iam.eks_cluster_role_arn
  node_role_arn      = module.iam.eks_node_role_arn
  cluster_sg_id      = module.security.eks_cluster_sg_id
  nodes_sg_id        = module.security.eks_nodes_sg_id
  kms_key_arn        = module.kms.key_arn
  gpu_instance_types = var.gpu_instance_types
  tags               = locals.tags
}

module "opensearch" {
  source             = "../../modules/opensearch"
  environment        = var.environment
  vpc_id             = module.networking.vpc_id
  subnet_ids         = module.networking.private_subnets
  security_group_ids = [module.security.opensearch_sg_id]
  kms_key_arn        = module.kms.key_arn
  tags               = locals.tags
}

module "mlflow" {
  source             = "../../modules/mlflow"
  environment        = var.environment
  s3_bucket_id       = module.s3.mlflow_bucket_id
  s3_access_role_arn = module.iam.s3_access_role_arn
  depends_on         = [module.eks]
}

module "kubeflow" {
  source      = "../../modules/kubeflow"
  environment = var.environment
  depends_on  = [module.eks]
}

module "ray" {
  source      = "../../modules/ray"
  environment = var.environment
  depends_on  = [module.eks]
}

module "airflow" {
  source      = "../../modules/airflow"
  environment = var.environment
  depends_on  = [module.eks]
}

module "kserve" {
  source      = "../../modules/kserve"
  environment = var.environment
  depends_on  = [module.eks]
}

module "argocd" {
  source      = "../../modules/argocd"
  environment = var.environment
  depends_on  = [module.eks]
}

module "monitoring" {
  source      = "../../modules/monitoring"
  environment = var.environment
  depends_on  = [module.eks]
}

module "logging" {
  source      = "../../modules/logging"
  environment = var.environment
  depends_on  = [module.eks]
}

module "vector_db" {
  source      = "../../modules/vector-db"
  environment = var.environment
  depends_on  = [module.eks]
}

module "llm_serving" {
  source            = "../../modules/llm-serving"
  environment       = var.environment
  model_name        = var.model_name
  huggingface_token = var.huggingface_token
  depends_on        = [module.eks]
}
