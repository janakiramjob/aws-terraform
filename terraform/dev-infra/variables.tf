variable "aws_region" {
  description = "AWS region in which to deploy resources."
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Short project name used as a prefix for resource naming."
  type        = string
  default     = "dev-infra"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "Availability zone for the public subnet."
  type        = string
  default     = "us-east-2a"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance."
  type        = string
  default     = "ami-083bf8d3497d48a6d"
}

variable "instance_type" {
  description = "Instance type for the EC2 instance."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of an existing EC2 key pair to associate with the instance. Leave null to launch without one."
  type        = string
  default     = null
}

variable "s3_bucket_name" {
  description = "Globally unique name for the application S3 bucket."
  type        = string
  default     = "dev-infra-app-data-bucket"
}

variable "ssm_parameters" {
  description = "Map of SSM Parameter Store parameters to create."
  type = map(object({
    name        = string
    description = optional(string, "")
    type        = optional(string, "String")
    value       = string
    tier        = optional(string, "Standard")
    key_id      = optional(string)
  }))
  default = {
    environment = {
      name        = "/dev-infra/environment"
      description = "Current deployment environment"
      type        = "String"
      value       = "dev"
    }
  }
}

variable "lambda_schedule_expression" {
  description = "EventBridge schedule expression controlling how often the EBS cleanup Lambda runs."
  type        = string
  default     = "rate(10 hours)"
}

variable "ebs_volume_size_threshold_gib" {
  description = "Volumes smaller than this size (in GiB) are eligible for deletion by the cleanup Lambda."
  type        = number
  default     = 1
}

variable "tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
  default = {
    Project   = "dev-infra"
    ManagedBy = "terraform"
  }
}
