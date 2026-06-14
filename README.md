# Enterprise-Grade LMOps Platform on AWS

This repository provisions a highly scalable, secure, and production-ready infrastructure platform for LLM training, fine-tuning (including LoRA/QLoRA), RAG applications, model serving, tracking, and GitOps deployments on AWS.

## 1. Directory Structure

```
d:\Enterprise-LLMOps-infra/
├── .github/
│   └── workflows/
│       ├── terraform-plan.yml             # PR planning CI pipeline
│       └── terraform-apply.yml            # Main branch deployment CD pipeline
├── bootstrap/
│   ├── main.tf                            # Bootstrapping S3 state & DynamoDB lock table
│   ├── variables.tf
│   └── outputs.tf
├── environments/
│   ├── dev/
│   │   ├── main.tf                        # Dev orchestration
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── terraform.tfvars
│   │   └── backend.tf
│   ├── stage/
│   │   ├── main.tf                        # Stage orchestration
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── terraform.tfvars
│   │   └── backend.tf
│   └── prod/
│       ├── main.tf                        # Prod orchestration
│       ├── variables.tf
│       ├── outputs.tf
│       ├── terraform.tfvars
│       └── backend.tf
└── modules/
    ├── networking/                        # Multi-AZ VPC network
    ├── security/                          # Security Group controls
    ├── iam/                               # Least-privilege roles & IRSA bindings
    ├── eks/                               # Managed, Spot & GPU Node pools
    ├── ecr/                               # Private container repository
    ├── s3/                                # Encrypted datasets & artifact lake
    ├── kms/                               # Encryption keys (CMKs)
    ├── opensearch/                        # Vector search & RAG database
    ├── ray/                               # Ray cluster Operator for distributed training
    ├── kubeflow/                          # PyTorchJob/TFJob training operator
    ├── mlflow/                            # Tracking server & Model Registry
    ├── airflow/                           # Pipeline scheduler orchestrator
    ├── kserve/                            # Advanced serving control plane
    ├── argocd/                            # GitOps CD engine
    ├── monitoring/                        # Prometheus, Grafana & OpenTelemetry
    ├── logging/                           # Grafana Loki & Promtail log collector
    ├── vector-db/                         # High-performance Qdrant cluster
    └── llm-serving/                       # vLLM container orchestration templates
```

---

## 2. Architecture Diagram

```mermaid
graph TD
    subgraph AWS Cloud
        subgraph VPC [VPC: 10.x.0.0/16]
            subgraph Public Subnets [3x Public Subnets]
                IGW[Internet Gateway]
                NAT[NAT Gateway]
            end
            
            subgraph Private Subnets [3x Private Subnets]
                subgraph EKS [EKS Cluster]
                    SystemNG[System Node Group]
                    SpotNG[Spot CPU Node Group]
                    GPUNG[GPU Node Group: g5/p4d]
                    
                    subgraph Kubeflow & Ray [Training Layer]
                        KBO[Kubeflow Training Operator]
                        RO[KubeRay Operator]
                    end
                    
                    subgraph Serving & Apps [Serving Layer]
                        KSE[KServe Engine]
                        vLLM[vLLM Inference Pods]
                        AF[Airflow Engine]
                        MLF[MLflow Tracking Server]
                        QDR[Qdrant Vector DB]
                    end
                    
                    subgraph Monitoring Layer [Observability]
                        PROM[Prometheus]
                        GRAF[Grafana]
                        OTEL[OpenTelemetry Collector]
                        LOKI[Loki Log Aggregator]
                      end
                end
                
                OPS[OpenSearch Vector Domain]
            end
        end
        
        S3D[S3 Data Lake Buckets]
        KMS[KMS Keys]
        ECR[Private ECR Registries]
    end

    User((DevOps / MLE)) -->|Git Commit| GitHub[GitHub Repo]
    GitHub -->|GitHub Actions| TF[Terraform Apply]
    TF -->|Provision| VPC
    TF -->|Register| ECR
    Argo[ArgoCD] -->|Sync Manifests| EKS
```

---

## 3. Deployment Guide

### Step 1: Bootstrap Remote State
Before configuring environments, deploy the S3 state bucket and DynamoDB locking table:
```bash
cd bootstrap
terraform init
terraform apply -auto-approve
```
*Note the outputs: `state_bucket_name` and `dynamodb_table_name`.*

### Step 2: Configure Environment Backends
Update `backend.tf` in your target environment (e.g., `environments/dev/backend.tf`) with the output bucket name.

### Step 3: Deploy Infrastructure
```bash
cd ../environments/dev
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -auto-approve -var-file="terraform.tfvars"
```

---

## 4. Terraform Workflow

The development lifecycle enforces strict CI/CD guidelines:
1. **Local Development**: Engineers write code, format using `terraform fmt -recursive`, and validate locally.
2. **Pull Request**: A PR to `main` triggers `.github/workflows/terraform-plan.yml`, which executes `terraform fmt -check`, `terraform validate`, and runs a dry-run `terraform plan`.
3. **Merge and Apply**: Merging to `main` triggers `.github/workflows/terraform-apply.yml`, executing the change directly to the target environment state.

---

## 5. Security Design

- **Least Privilege (IRSA)**: Kubernetes ServiceAccounts use OIDC to assume narrow AWS IAM roles via Web Identity Tokens. Standard pods have no default EC2 instance profile access.
- **Data Encryption**: All S3 buckets, ECR registries, EBS volumes, and OpenSearch indexes use Customer Managed Keys (CMK) configured in the `kms` module with rotation enabled.
- **Network Isolation**: All training and serving workloads run inside isolated Private Subnets. Security Groups enforce strict ingress restrictions, allowing only required inter-pod communications.

---

## 6. Cost Estimation (Monthly Example - Dev)

| Service | Configuration | Quantity | Monthly Cost (Est.) |
| :--- | :--- | :--- | :--- |
| **EKS Control Plane** | AWS EKS Cluster | 1 | $73.00 |
| **System Instances** | t3.medium On-Demand | 2 | $30.36 |
| **Spot Nodes** | m5.xlarge Spot | 1-10 (Avg 2) | $46.72 |
| **GPU Instances** | g5.2xlarge On-Demand | 1 (Autoscaling) | $889.12 |
| **OpenSearch** | t3.medium.search | 2 | $105.12 |
| **NAT Gateways** | Elastic NAT Gateway | 1 | $32.85 |
| **S3 & Data Lakes** | 1 TB Standard Storage | - | $23.00 |
| **Total Est.** | - | - | **~$1,200.17 / month** |

---

## 7. Scaling Strategy

- **Cluster Autoscaler**: Integrates EKS with AWS Auto Scaling Groups (ASGs). Scale-up is triggered dynamically when pending pods cannot schedule due to resource exhaustion.
- **Horizontal Pod Autoscaling (HPA)**: vLLM serving workloads scale horizontally based on concurrency limits, token latency throughput, or custom GPU duty cycle metrics exposed via Prometheus.
- **Spot Interruption Management**: Non-critical training worker jobs use Spot Node pools. AWS node termination handlers gracefully checkpoint training states when AWS reclaims spot capacity.

---

## 8. Disaster Recovery (DR) Strategy

- **Backup and Restore**: S3 buckets leverage cross-region replication (CRR) and versioning. Velero is installed on the EKS cluster to take routine backups of all Kubernetes resource configurations and persistent volumes to S3.
- **Multi-Region Strategy**: In case of a primary region outage, the GitOps infrastructure is designed to redeploy the networking and cluster resources immediately to a secondary AWS region using a single variable update (`aws_region`).
- **State Store Resiliency**: MLflow registry models are versioned on S3, allowing instant rebuilds of serving nodes from any historical checkpoint.

---

## 9. Interview Questions and Answers

#### Q1: How does IAM Roles for Service Accounts (IRSA) secure AWS resource access for Kubernetes pods?
**Answer**: IRSA establishes trust between the EKS OIDC provider and AWS IAM. Kubernetes mounts a projected service account token volume inside the pod container. The pod then assumes the target IAM role using `AssumeRoleWithWebIdentity` without requiring static credentials or broad node-level IAM instance profiles.

#### Q2: What is the benefit of splitting the EKS cluster nodes into System, Spot, and GPU pools?
**Answer**: Split pools optimize cost and resource efficiency. System pods (CoreDNS, kube-proxy, controllers) run on stable, low-cost t3.medium On-Demand nodes. Intermittent compute tasks (Airflow tasks, data processing) run on Spot node groups. Expensive GPU resources (g5/p4d) are isolated in GPU pools with taints and tolerations, running only active training/inference workloads.

#### Q3: Why do we use OpenSearch along with a dedicated Vector DB like Qdrant?
**Answer**: OpenSearch is excellent for hybrid search (combining traditional BM25 keyword matching with dense vector embeddings) and enterprise logging. A dedicated database like Qdrant is optimized specifically for sub-millisecond, high-dimensional similarity search at scale, offering highly efficient indexing algorithms (HNSW) for RAG applications.
