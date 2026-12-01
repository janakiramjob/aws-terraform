output "role_name" {
  description = "Name of the created IAM role."
  value       = aws_iam_role.this.name
}

output "role_arn" {
  description = "ARN of the created IAM role."
  value       = aws_iam_role.this.arn
}

output "policy_arn" {
  description = "ARN of the customer-managed policy attached to the role, if any statements were provided."
  value       = length(var.policy_statements) > 0 ? aws_iam_policy.this[0].arn : null
}
