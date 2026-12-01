variable "parameters" {
  description = "Map of SSM Parameter Store parameters to create, keyed by a local identifier."
  type = map(object({
    name        = string
    description = optional(string, "")
    type        = optional(string, "String")
    value       = string
    tier        = optional(string, "Standard")
    key_id      = optional(string)
  }))
  default = {}

  validation {
    condition = alltrue([
      for p in var.parameters : contains(["String", "StringList", "SecureString"], p.type)
    ])
    error_message = "Each parameter's type must be one of String, StringList, or SecureString."
  }

  validation {
    condition = alltrue([
      for p in var.parameters : contains(["Standard", "Advanced", "Intelligent-Tiering"], p.tier)
    ])
    error_message = "Each parameter's tier must be one of Standard, Advanced, or Intelligent-Tiering."
  }
}

variable "tags" {
  description = "Common tags applied to all parameters created by this module."
  type        = map(string)
  default     = {}
}
