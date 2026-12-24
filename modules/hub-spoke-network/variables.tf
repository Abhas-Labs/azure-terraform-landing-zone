variable "environment" {
  description = "Environment identifier (e.g., dev, uat, prod)."
  type        = string
}

variable "location" {
  description = "Azure region for the spoke network."
  type        = string
}

variable "resource_group_name" {
  description = "Target resource group name."
  type        = string
}

variable "vnet_name" {
  description = "Name of the Virtual Network."
  type        = string
}

variable "address_space" {
  description = "CIDR address space for the Virtual Network."
  type        = list(string)
}

variable "subnets" {
  description = "Map of subnets to create inside the Virtual Network."
  type = map(object({
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
  }))
}

variable "nsg_rules" {
  description = "List of NSG security rules rendered via a dynamic block."
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}

variable "tags" {
  description = "Resource tags."
  type        = map(string)
  default     = {}
}
