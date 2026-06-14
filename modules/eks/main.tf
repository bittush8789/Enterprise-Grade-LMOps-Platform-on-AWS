resource "aws_eks_cluster" "main" {
  name     = "${var.environment}-eks"
  role_arn = var.cluster_role_arn
  version  = "1.30"

  vpc_config {
    subnet_ids              = var.subnet_ids
    security_group_ids      = [var.cluster_sg_id]
    endpoint_private_access = true
    endpoint_public_access  = true
  }

  encryption_config {
    resources = ["secrets"]
    provider {
      key_arn = var.kms_key_arn
    }
  }

  tags = var.tags
}

data "tls_certificate" "eks" {
  url = aws_eks_cluster.main.identity[0].oidc[0].issuer
}

resource "aws_iam_openid_connect_provider" "eks" {
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.eks.certificates[0].sha1_fingerprint]
  url             = aws_eks_cluster.main.identity[0].oidc[0].issuer
}

# General Purpose Managed Node Group (On-Demand CPU)
resource "aws_eks_node_group" "system" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.environment}-system-nodes"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.subnet_ids

  scaling_config {
    desired_size = 2
    max_size     = 5
    min_size     = 2
  }

  update_config {
    max_unavailable = 1
  }

  instance_types = ["t3.medium"]

  tags = merge(
    var.tags,
    {
      "k8s.io/cluster-autoscaler/enabled"                 = "true"
      "k8s.io/cluster-autoscaler/${var.environment}-eks" = "owned"
    }
  )
}

# Spot CPU Node Group (For transient or worker workloads)
resource "aws_eks_node_group" "spot_cpu" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.environment}-spot-cpu-nodes"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.subnet_ids
  capacity_type   = "SPOT"

  scaling_config {
    desired_size = 1
    max_size     = 10
    min_size     = 0
  }

  instance_types = ["m5.xlarge", "c5.xlarge"]

  tags = merge(
    var.tags,
    {
      "k8s.io/cluster-autoscaler/enabled"                 = "true"
      "k8s.io/cluster-autoscaler/${var.environment}-eks" = "owned"
    }
  )
}

# Dedicated GPU Node Group for LLM Fine-Tuning & Inference
resource "aws_eks_node_group" "gpu" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.environment}-gpu-nodes"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.subnet_ids

  scaling_config {
    desired_size = 1
    max_size     = 4
    min_size     = 0
  }

  instance_types = var.gpu_instance_types

  labels = {
    "nvidia.com/gpu" = "true"
    "node.kubernetes.io/instance-type" = "gpu"
  }

  taint {
    key    = "nvidia.com/gpu"
    value  = "true"
    effect = "NO_SCHEDULE"
  }

  tags = merge(
    var.tags,
    {
      "k8s.io/cluster-autoscaler/enabled"                 = "true"
      "k8s.io/cluster-autoscaler/${var.environment}-eks" = "owned"
    }
  )
}
