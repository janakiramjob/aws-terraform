data "aws_caller_identity" "current" {}

locals {
  name_prefix          = "${var.project_name}-${var.environment}"
  lambda_function_name = "${local.name_prefix}-ebs-cleanup"
}

module "vpc" {
  source = "../modules/vpc"

  name_prefix        = local.name_prefix
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
  tags               = var.tags
}

module "ec2" {
  source = "../modules/ec2"

  name_prefix        = local.name_prefix
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.vpc.public_subnet_id
  security_group_ids = [module.vpc.security_group_id]
  key_name           = var.key_name
  tags               = var.tags
}

module "s3" {
  source = "../modules/s3"

  bucket_name         = var.s3_bucket_name
  versioning_enabled  = true
  sse_algorithm       = "AES256"
  block_public_access = true

  lifecycle_rules = [
    {
      id                                 = "expire-noncurrent-versions"
      enabled                            = true
      noncurrent_version_expiration_days = 90
    }
  ]

  tags = var.tags
}

module "ssm" {
  source = "../modules/ssm"

  parameters = var.ssm_parameters
  tags       = var.tags
}

# IAM role and least-privilege policy for the EBS cleanup Lambda: it may
# only describe/delete EBS volumes and write its own CloudWatch logs.
module "lambda_iam" {
  source = "../modules/iam"

  role_name            = "${local.lambda_function_name}-role"
  assume_role_services = ["lambda.amazonaws.com"]
  policy_name          = "${local.lambda_function_name}-policy"

  policy_statements = [
    {
      sid       = "DescribeVolumes"
      effect    = "Allow"
      actions   = ["ec2:DescribeVolumes"]
      resources = ["*"]
    },
    {
      sid       = "DeleteSmallAvailableVolumes"
      effect    = "Allow"
      actions   = ["ec2:DeleteVolume"]
      resources = ["*"]
    },
    {
      sid    = "LambdaLogging"
      effect = "Allow"
      actions = [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
      ]
      resources = [
        "arn:aws:logs:${var.aws_region}:${data.aws_caller_identity.current.account_id}:log-group:/aws/lambda/${local.lambda_function_name}:*"
      ]
    },
  ]

  tags = var.tags
}

module "lambda" {
  source = "../modules/lambda"

  function_name      = local.lambda_function_name
  description        = "Deletes available EBS volumes smaller than ${var.ebs_volume_size_threshold_gib}GiB on a schedule"
  execution_role_arn = module.lambda_iam.role_arn

  environment_variables = {
    VOLUME_SIZE_THRESHOLD_GIB = tostring(var.ebs_volume_size_threshold_gib)
    LOG_LEVEL                 = "INFO"
  }

  schedule_expression = var.lambda_schedule_expression
  tags                = var.tags
}
