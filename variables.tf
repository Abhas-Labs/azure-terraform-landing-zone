variable "common_tags" {
  description = "Common governance tags applied across all Azure resources."
  type        = map(string)
  default = {
    ManagedBy  = "Terraform"
    Governance = "CAF-Landing-Zone"
  }
}

variable "resource_groups" {
  description = "Map of resource groups to provision."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "spoke_networks" {
  description = "Map of spoke virtual networks with subnets and dynamic NSG rules."
  type = map(object({
    rg_key        = string
    location      = string
    vnet_name     = string
    address_space = list(string)
    subnets = map(object({
      address_prefixes  = list(string)
      service_endpoints = optional(list(string), [])
    }))
    nsg_rules = list(object({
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
  }))
}
