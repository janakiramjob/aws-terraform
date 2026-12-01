variable "name_prefix" {
  description = "Prefix used for naming all resources created by this module."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.name_prefix))
    error_message = "name_prefix must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string

  validation {
    condition     = can(cidrhost(var.public_subnet_cidr, 0))
    error_message = "public_subnet_cidr must be a valid IPv4 CIDR block."
  }
}

variable "availability_zone" {
  description = "Availability zone in which to create the public subnet."
  type        = string
}

variable "enable_dns_support" {
  description = "Whether DNS resolution is supported within the VPC."
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Whether instances with public IPs get DNS hostnames in the VPC."
  type        = bool
  default     = true
}

variable "map_public_ip_on_launch" {
  description = "Whether instances launched into the public subnet receive a public IP by default."
  type        = bool
  default     = true
}

variable "ingress_rules" {
  description = "List of ingress rules to apply to the security group. CIDR blocks default to the VPC CIDR when left empty."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = optional(list(string), [])
  }))
  default = [
    {
      description = "SSH from within the VPC"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = []
    },
    {
      description = "HTTP from within the VPC"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = []
    },
    {
      description = "HTTPS from within the VPC"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = []
    },
    {
      description = "DNS from within the VPC"
      from_port   = 53
      to_port     = 53
      protocol    = "udp"
      cidr_blocks = []
    },
  ]
}

variable "tags" {
  description = "Common tags applied to all resources created by this module."
  type        = map(string)
  default     = {}
}
