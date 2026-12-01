variable "function_name" {
  description = "Name of the Lambda function."
  type        = string
}

variable "description" {
  description = "Description of the Lambda function."
  type        = string
  default     = "Deletes available EBS volumes smaller than the configured size threshold."
}

variable "source_dir" {
  description = "Path to the directory containing the Lambda function source code to be zipped. Defaults to this module's bundled src/ directory."
  type        = string
  default     = null
}

variable "handler" {
  description = "Function entrypoint, in the form file.function."
  type        = string
  default     = "lambda_function.lambda_handler"
}

variable "runtime" {
  description = "Lambda runtime identifier."
  type        = string
  default     = "python3.12"
}

variable "timeout" {
  description = "Function timeout, in seconds."
  type        = number
  default     = 60
}

variable "memory_size" {
  description = "Amount of memory, in MB, allocated to the function."
  type        = number
  default     = 128
}

variable "execution_role_arn" {
  description = "ARN of the IAM role the Lambda function will assume for execution."
  type        = string
}

variable "environment_variables" {
  description = "Environment variables passed to the Lambda function."
  type        = map(string)
  default = {
    VOLUME_SIZE_THRESHOLD_GIB = "1"
    LOG_LEVEL                 = "INFO"
  }
}

variable "schedule_expression" {
  description = "EventBridge schedule expression that triggers the function."
  type        = string
  default     = "rate(10 hours)"
}

variable "log_retention_days" {
  description = "Number of days to retain Lambda CloudWatch log events."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Common tags applied to all resources created by this module."
  type        = map(string)
  default     = {}
}
