# TODO (Part 1): the module inputs, each with a description and a type.
#

variable "name" {
  description = "Environment name, used in every resource name"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{2,20}$", var.name))
    error_message = "name given must be 2 - 20 characters, lowercase letters, numbers and -"
  }
}

variable "cidr" {
  description = "Address range of the VPC"
  type        = string

  validation {
    condition     = can(cidrhost(var.cidr, 0)) && can(regex("/(1[6-9]|20)$", var.cidr))
    error_message = "cidr must be a valid CIDR block between the /16 or /24 prefixes"
  }
}

variable "az_count" {
  description = "How many availability zones to use"
  type        = number
  default     = 2

  validation {
    condition     = var.az_count >= 1 && var.az_count <= 3
    error_message = "az_count must be 1, 2 or 3."
  }
}

variable "enable_nat" {
  description = "Create a NAT Gateway for the private subnets (costs money every hour)"
  type        = bool
  default     = false
}