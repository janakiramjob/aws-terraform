output "vpc_id" {
  description = "ID of the created VPC."
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "ID of the public subnet."
  value       = module.vpc.public_subnet_id
}

output "security_group_id" {
  description = "ID of the shared public security group."
  value       = module.vpc.security_group_id
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance."
  value       = module.ec2.instance_id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = module.ec2.public_ip
}

output "s3_bucket_id" {
  description = "Name of the application S3 bucket."
  value       = module.s3.bucket_id
}

output "s3_bucket_arn" {
  description = "ARN of the application S3 bucket."
  value       = module.s3.bucket_arn
}

output "lambda_function_name" {
  description = "Name of the EBS cleanup Lambda function."
  value       = module.lambda.function_name
}

output "lambda_function_arn" {
  description = "ARN of the EBS cleanup Lambda function."
  value       = module.lambda.function_arn
}

output "lambda_role_arn" {
  description = "ARN of the IAM role used by the EBS cleanup Lambda function."
  value       = module.lambda_iam.role_arn
}

output "ssm_parameter_names" {
  description = "Map of SSM Parameter Store parameter names created."
  value       = module.ssm.parameter_names
}
