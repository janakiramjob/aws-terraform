variable "role_name" {
  description = "Name of the IAM role to create."
  type        = string
}

variable "assume_role_services" {
  description = "List of AWS service principals (e.g. lambda.amazonaws.com) allowed to assume this role."
  type        = list(string)

  validation {
    condition     = length(var.assume_role_services) > 0
    error_message = "At least one service principal must be provided."
  }
}

variable "policy_name" {
  description = "Name of the inline/customer-managed IAM policy to attach to the role."
  type        = string
}

variable "policy_statements" {
  description = "List of IAM policy statements (least-privilege) to grant to the role."
  type = list(object({
    sid       = string
    effect    = optional(string, "Allow")
    actions   = list(string)
    resources = list(string)
  }))
  default = []
}

variable "managed_policy_arns" {
  description = "List of existing AWS managed or customer-managed policy ARNs to attach to the role."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Common tags applied to the IAM role and policy."
  type        = map(string)
  default     = {}
}
