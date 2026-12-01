variable "name_prefix" {
  description = "Prefix used for naming resources created by this module."
  type        = string
}

variable "ami_id" {
  description = "AMI ID to launch the instance from."
  type        = string

  validation {
    condition     = can(regex("^ami-[a-f0-9]+$", var.ami_id))
    error_message = "ami_id must be a valid AMI identifier, e.g. ami-0123456789abcdef0."
  }
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "ID of the subnet the instance will be deployed into."
  type        = string
}

variable "security_group_ids" {
  description = "List of security group IDs to attach to the instance."
  type        = list(string)

  validation {
    condition     = length(var.security_group_ids) > 0
    error_message = "At least one security group ID must be provided."
  }
}

variable "key_name" {
  description = "Name of an existing EC2 key pair to associate with the instance. Leave null to launch without a key pair."
  type        = string
  default     = null
}

variable "root_volume_size" {
  description = "Size of the root EBS volume in GiB."
  type        = number
  default     = 8
}

variable "root_volume_type" {
  description = "Type of the root EBS volume."
  type        = string
  default     = "gp3"
}

variable "monitoring" {
  description = "Whether to enable detailed monitoring for the instance."
  type        = bool
  default     = false
}

variable "iam_instance_profile" {
  description = "Name of an IAM instance profile to associate with the instance. Leave null to launch without one."
  type        = string
  default     = null
}

variable "tags" {
  description = "Common tags applied to all resources created by this module."
  type        = map(string)
  default     = {}
}
