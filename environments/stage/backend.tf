terraform {
  backend "s3" {
    bucket         = "enterprise-lmops-state-bootstrap"
    key            = "stage/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-bootstrap"
    encrypt        = true
  }
}
