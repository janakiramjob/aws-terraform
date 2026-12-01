terraform {
  backend "s3" {
    bucket = "qa-efs-s3-logs-poc"
    key    = "s3-backend/dev-infra/terraform.tfstate"
    region = "eu-west-1"

    # State is stored encrypted at rest. If concurrent runs become a
    # concern, add a dynamodb_table attribute (or upgrade to Terraform
    # >= 1.10's native S3 locking) for state locking.
    encrypt = true
  }
}
